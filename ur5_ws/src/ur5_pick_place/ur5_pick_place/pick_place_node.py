import time

import rclpy
from rclpy.node import Node
from std_msgs.msg import Bool, Float64MultiArray, String
from trajectory_msgs.msg import JointTrajectory, JointTrajectoryPoint


class PickPlaceNode(Node):
    def __init__(self):
        super().__init__('pick_place_node')

        self.arm_pub = self.create_publisher(
            JointTrajectory,
            '/scaled_joint_trajectory_controller/joint_trajectory',
            10
        )

        self.gripper_pub = self.create_publisher(
            Float64MultiArray,
            '/gripper_controller/commands',
            10
        )

        self.info_pub = self.create_publisher(
            String,
            '/pick_place_info',
            10
        )

        self.digital_out_pub = self.create_publisher(
            Bool,
            '/digital_output',
            10
        )

        self.digital_input_state = False

        self.digital_in_sub = self.create_subscription(
            Bool,
            '/digital_input',
            self.digital_input_callback,
            10
        )

        self.get_logger().info('Nodo pick_place_node iniciado')
        time.sleep(2.0)
        self.run_routine()

    def digital_input_callback(self, msg):
        self.digital_input_state = msg.data

    def publish_info(self, text):
        msg = String()
        msg.data = text
        self.info_pub.publish(msg)
        self.get_logger().info(text)

    def move_arm(self, positions, duration_sec=5):
        msg = JointTrajectory()
        msg.joint_names = [
            'shoulder_pan_joint',
            'shoulder_lift_joint',
            'elbow_joint',
            'wrist_1_joint',
            'wrist_2_joint',
            'wrist_3_joint'
        ]

        point = JointTrajectoryPoint()
        point.positions = positions
        point.velocities = [0.0] * 6
        point.time_from_start.sec = duration_sec
        point.time_from_start.nanosec = 0

        msg.points.append(point)
        self.arm_pub.publish(msg)
        self.get_logger().info(f'Moviendo brazo a: {positions}')
        time.sleep(duration_sec + 1)

    def command_gripper(self, value):
        msg = Float64MultiArray()
        msg.data = [value, value]
        self.gripper_pub.publish(msg)
        self.get_logger().info(f'Comando gripper enviado: {msg.data}')
        time.sleep(2)

    def wait_for_digital_input(self):
        self.publish_info('Esperando entrada digital para continuar...')
        while rclpy.ok() and not self.digital_input_state:
            rclpy.spin_once(self, timeout_sec=0.1)
        self.publish_info('Entrada digital recibida, continuando rutina')

    def activate_digital_output(self, state):
        msg = Bool()
        msg.data = state
        self.digital_out_pub.publish(msg)
        self.publish_info(f'Salida digital activada: {state}')
        time.sleep(1)

    def run_routine(self):
        self.publish_info('Iniciando rutina Pick and Place')

        # Punto 1
        self.publish_info('Punto 1: HOME')
        self.move_arm([0.0, -1.57, 1.57, -1.57, -1.57, 0.0], 5)
        self.command_gripper(0.8)

        # Punto 2
        self.publish_info('Punto 2: PICK')
        self.move_arm([-1.2, -1.0, 1.0, -1.0, -1.57, -0.8], 5)
        self.wait_for_digital_input()

        # Punto 3
        self.publish_info('Punto 3: PLACE')
        self.move_arm([1.2, -0.8, 0.8, -1.2, -1.57, 0.8], 5)
        self.activate_digital_output(True)
        self.command_gripper(0.0)

        self.publish_info('Rutina finalizada')


def main(args=None):
    rclpy.init(args=args)
    node = PickPlaceNode()
    rclpy.shutdown()


if __name__ == '__main__':
    main()
