# UR5 Pick and Place en ROS 2 Jazzy

Este repositorio contiene la solución desarrollada para el taller de robótica basado en la simulación de un manipulador UR5 con gripper en ROS 2 Jazzy.

## Contenido
- Paquete `ur5_pick_place` con un nodo para ejecutar una rutina tipo Pick and Place.
- Evidencias de simulación en RViz y Gazebo.
- Publicación de comandos al brazo mediante `JointTrajectory`.
- Simulación de entrada y salida digital usando tópicos ROS 2.

## Requisitos
- Ubuntu
- ROS 2 Jazzy
- Gazebo Sim
- Paquetes del repositorio base:
  - `ur5_robotiq_description`
  - `ur5_robotiq_bringup`

## Ejecución
### 1. Compilar el paquete
```bash
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
colcon build --packages-select ur5_pick_place
source ~/ur5_ws/install/setup.bash
