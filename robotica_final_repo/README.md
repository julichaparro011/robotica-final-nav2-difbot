# Proyecto Final - Robótica Móvil Autónoma

Este repositorio contiene el desarrollo del proyecto final de Robótica Móvil Autónoma usando ROS 2 Jazzy, Gazebo Sim y Nav2.

## Integrantes

- Juliana Chaparro Álvarez
- Nicolás Guzmán Muñoz

## Descripción general

El proyecto implementa una arquitectura base para un robot diferencial simulado en Gazebo Sim. El desarrollo incluye:

- Modelo URDF/Xacro del robot diferencial.
- Plugin de control diferencial `DiffDrive`.
- Publicación de odometría en `/odom`.
- Sensor IMU simulado en `/imu`.
- Sensor Lidar simulado en `/scan`.
- Fusión sensorial con `robot_localization`.
- Configuración de SLAM Toolbox.
- Configuración de AMCL.
- Configuración parcial de Nav2.
- Nodo propio de misión autónoma basado en waypoints.

## Estructura del repositorio

```text
src/
├── dif_bot_description/
│   ├── urdf/
│   ├── launch/
│   ├── config/
│   └── maps/
│
└── dif_bot_missions/
    ├── config/
    │   └── waypoints.yaml
    └── dif_bot_missions/
        └── mission_node.py