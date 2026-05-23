#!/usr/bin/env python3

import math
import threading
import yaml

import rclpy
from rclpy.node import Node
from rclpy.executors import MultiThreadedExecutor

from geometry_msgs.msg import PoseStamped
from std_srvs.srv import Trigger
from nav2_simple_commander.robot_navigator import BasicNavigator, TaskResult


def yaw_to_quaternion(yaw):
    """
    Convierte un ángulo yaw en radianes a cuaternión.
    Como el robot trabaja en 2D, roll = 0 y pitch = 0.
    """
    qz = math.sin(yaw / 2.0)
    qw = math.cos(yaw / 2.0)
    return qz, qw


class MissionServiceNode(Node):
    def __init__(self, navigator):
        super().__init__('dif_bot_mission_node')

        self.navigator = navigator
        self.mission_running = False

        self.declare_parameter(
            'waypoints_file',
            '/home/julichapa11/ros2_ws/src/dif_bot_missions/config/waypoints.yaml'
        )

        self.start_service = self.create_service(
            Trigger,
            'start_mission',
            self.start_mission_callback
        )

        self.get_logger().info('Nodo de misión iniciado.')
        self.get_logger().info('Servicio disponible: /start_mission')

    def start_mission_callback(self, request, response):
        if self.mission_running:
            response.success = False
            response.message = 'La misión ya se está ejecutando.'
            return response

        self.mission_running = True

        mission_thread = threading.Thread(target=self.execute_mission)
        mission_thread.daemon = True
        mission_thread.start()

        response.success = True
        response.message = 'Misión iniciada correctamente.'
        return response

    def load_waypoints(self):
        waypoints_file = self.get_parameter('waypoints_file').value

        self.get_logger().info(f'Cargando waypoints desde: {waypoints_file}')

        with open(waypoints_file, 'r') as file:
            data = yaml.safe_load(file)

        return data['waypoints']

    def create_pose(self, x, y, yaw):
        pose = PoseStamped()
        pose.header.frame_id = 'map'
        pose.header.stamp = self.get_clock().now().to_msg()

        pose.pose.position.x = float(x)
        pose.pose.position.y = float(y)
        pose.pose.position.z = 0.0

        qz, qw = yaw_to_quaternion(float(yaw))
        pose.pose.orientation.x = 0.0
        pose.pose.orientation.y = 0.0
        pose.pose.orientation.z = qz
        pose.pose.orientation.w = qw

        return pose

    def execute_mission(self):
        try:
            waypoints = self.load_waypoints()

            self.get_logger().info('Esperando a que Nav2 esté activo...')
            self.navigator.waitUntilNav2Active()

            for wp in waypoints:
                name = wp.get('name', 'waypoint')
                x = wp['x']
                y = wp['y']
                yaw = wp['yaw']

                self.get_logger().info(
                    f'Enviando meta: {name} -> x={x}, y={y}, yaw={yaw}'
                )

                goal_pose = self.create_pose(x, y, yaw)
                self.navigator.goToPose(goal_pose)

                while not self.navigator.isTaskComplete():
                    feedback = self.navigator.getFeedback()
                    if feedback:
                        self.get_logger().info(
                            f'Navegando hacia {name}... '
                            f'tiempo estimado restante: {feedback.estimated_time_remaining.sec} s'
                        )

                result = self.navigator.getResult()

                if result == TaskResult.SUCCEEDED:
                    self.get_logger().info(f'Meta alcanzada: {name}')
                elif result == TaskResult.CANCELED:
                    self.get_logger().warn(f'Meta cancelada: {name}')
                    break
                elif result == TaskResult.FAILED:
                    self.get_logger().error(f'Fallo al alcanzar la meta: {name}')
                    break

            self.get_logger().info('Misión finalizada.')

        except Exception as e:
            self.get_logger().error(f'Error durante la misión: {str(e)}')

        finally:
            self.mission_running = False


def main(args=None):
    rclpy.init(args=args)

    navigator = BasicNavigator()
    mission_node = MissionServiceNode(navigator)

    executor = MultiThreadedExecutor()
    executor.add_node(navigator)
    executor.add_node(mission_node)

    try:
        executor.spin()
    except KeyboardInterrupt:
        pass
    finally:
        mission_node.destroy_node()
        navigator.destroy_node()
        rclpy.shutdown()


if __name__ == '__main__':
    main()