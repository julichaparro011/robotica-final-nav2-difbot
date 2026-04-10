wsl
ros2 run demo_nodes_cpp talker
ros2 run demo_nodes_py listener
sudo apt-get install build-essential git cmake
sudo apt-get update
hostnamectl
locale
sudo apt update && sudo apt install locales
sudo locale-gen en_US en_US.UTF-8
sudo update-locale LC_ALL=en_US.UTF-8 LANG=en_US.UTF-8
export LANG=en_US.UTF-8
locale
sudo apt install software-properties-common
sudo add-apt-repository universe
sudo apt update && sudo apt install curl -y
export ROS_APT_SOURCE_VERSION=$(curl -s https://api.github.com/repos/ros-infrastructure/ros-apt-source/releases/latest | grep -F "tag_name" | awk -F\" '{print $4}')
curl -L -o /tmp/ros2-apt-source.deb "https://github.com/ros-infrastructure/ros-apt-source/releases/download/${ROS_APT_SOURCE_VERSION}/ros2-apt-source_${ROS_APT_SOURCE_VERSION}.$(. /etc/os-release && echo ${UBUNTU_CODENAME:-${VERSION_CODENAME}})_all.deb"
sudo dpkg -i /tmp/ros2-apt-source.deb
sudo apt update && sudo apt install ros-dev-tools
sudo apt update
sudo apt upgrade
sudo apt install ros-jazzy-desktop
sudo apt install terminator
sudo apt install gedit
pwd
ls
ls -a
nano .bashrc
terminator
gedit .bashrc
sudo apt - get update
sudo apt-get update
sudo apt install ignition-gazebo
sudo apt-get install ros-jazzy-ros-gz
gz sim empty . sdf
gz sim empty.sdf
sudo apt-get install gazebo
gazebo
sudo sh -c ’echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main " > /etc/apt/sources.list.d/ros2-latest.list’
sudo sh -c 'echo "deb [arch=$(dpkg --print-architecture)] http://packages.ros.org/ros2/ubuntu $(lsb_release -cs) main" > /etc/apt/sources.list.d/ros2-latest.list'
curl -s https://raw.githubusercontent.com/ros/rosdistro/master/ros.asc | sudo apt-key add -
sudo apt-get update
sudo apt-get install ros-iron-ros-gz
sudo apt-get install ros-jazzy-ros-gz
gazebo
gz
echo $ROS_DISTRO
sudo curl https://packages.osrfoundation.org/gazebo.gpg --output /usr/share/keyrings/pkgs-osrf-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/pkgs-osrf-archive-keyring.gpg] https://packages.osrfoundation.org/gazebo/ubuntu-stable $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/gazebo-stable.list > /dev/null
sudo apt-get update
sudo apt-get install gz-harmonic
gz --version
gz sim --verbose
ls
ls -a
mkdir Workspace_RBTC
cd Wor
cd Workspace_RBTC/
cd ..
sudo apt install python3-colcon-common-extensions
cd Workspace_RBTC/
mkdir -p ros_course_ws/src
ls
cd ros_course_ws/
ls}
ls
cd src
git clone https://github.com/ros2/examples src/examples -b jazzy
cd ..
colcon build --symlink-install
ls
cd src/
ls
la
cd ..
ls
ls install
sudo apt-get install octave
octave
octave --gui
ros2 run examples_rclcpp_minimal_publisher publisher_member_function
ros2 run examples_rclcpp_minimal_subscriber subscriber_member_function
cd Workspace_RBTC/
ls
cd ros_course_ws/
ls
cd src
ls
ls src
mv src/
mv src/examples/ .
ls
rmdir src
ls
cd..
cd ..
ls
colcon build --symlink-install --executor sequential
ls
rm -r build install log
colcon build --symlink-install --executor sequential
ls
cd ..
cd ros_course_ws/
cd src/
ls
cd ..

ls
cd ros_course_ws/
ls
source install/setup.bash
ls
ros2 run examples_rclcpp_minimal_publisher publisher_member_function
ros2 run examples_rclcpp_minimal_subscriber subscriber_member_function
terminator}
terminator
octave
ls
ls -all
gcc --version
g++ --version
clear
octave --gui
exit
ls
cd Workspace_MCEI/
ls
octave --gui
ls
nano falsa_posicion.cpp
g++ falsa_posicion.cpp -o falsa_posicion
./falsa_posicion
g++ falsa_posicion.cpp -o falsa_posicion
./falsa_posicion
dpkg -l | grep libgsl
clear
ls
sudo apt update
sudo apt install libgsl-dev
clear
nano falsa_posicion_gsl.cpp
clear
g++ falsa_posicion_gsl.cpp -o falsa_posicion_gsl -lgsl -lgslcblas -lm
./falsa_posicion_gsl
ls
ros2 run turtlesim turtlesim_node
ros2 node list
ros2 node info
ros2 turtlesim info
rqt_graph
ros2 pkg executables turtlesim
ros2 pkg executables
ros2 pkg list
ros2 run turtlesim turtlesim_teleop_key
ros2 run turtlesim turtlesim_teleop_key
terminator
ros2 run turtlesim turtlesim_node
ros2 node list
ros2 node info
rqt_graph
ros2 okg executables turtlesim
ros2 run turtlesim turtlesim_teleop_key
ros2 run turtlesim turtle_teleop_key 
ros2 run turtlesim turtlesim_node
free -h
ros2 command argments
cd Workspace_RBTC/
ros2 command argments
clear
source /opt/ros/jazzy/setup.bash
ros2 run turtlesim turtlesim_node
terminator
ros2 turtlesim turtlesim_node
ros2 run turtlesim turtlesim_node
terminator
clear
terminator
clear
terminator
ros2 run turtlesim turtlesim_node
terminator
ros2 run turtlesim turtlesim_node
termiantor
clear
terminator
ros2 topic list
ros2 interface show message_type 
ros2 interface show meesage_type 
ros2 topic info /turtle1/pose 
ros2 topic echo message
ros2 /turtle1/pose echo message
ros2 topic echo /turtle1/pose
ros2 run turtlesim turtle_teleop_key 
ros2 run turtlesim turtlesim_node
rqt_graph
octave --gui
cd Workspace_MCEI/
ls
ros2 topic info /turtle1/cmd_vel
ros2 interface show
ros2 topic echo /turtle1/cmd_vel
ros2 run turtlesim turtlesim_node
ros2 run turtlesim turtle_teleop_key 
ros2 service list
/clear
ros2 service call /clear std_srvs/srv/Empty
rose service type /clear
ros2 service type /clear
ros2 interface show /turtle1/set_pen turtlesim/srv/SetPen
clear
termina
clear
terminator
cd Workspace_MCEI/
ls
mkdir -p ceros_periodos
cd ceros_periodos
nano main.cpp
g++ -std=c++17 main.cpp -o ceros
./ceros
cd ~/Workspace_MCEI
./ceros_periodos/ceros
ls
cd ceros_periodos/
ls
nano main.cpp 
clear
cd ..
./ceros_periodos/ceros
cd ceros_periodos/
ls
nano main_compleja.cpp 
cd ceros_periodos/
cd ..
cd ceros_periodos/
ls
cd ..
cd ~/Workspace_MCEI/ceros_periodos
g++ -std=c++17 main_compleja.cpp -o ceros_compleja
./ceros_compleja
clear
cd ~/Workspace_MCEI
g++ -std=c++17 ceros_periodos/main_compleja.cpp -o ceros_compleja
./ceros_compleja
clear
cd ceros_periodos/
ls
nano irregular_gsl.cpp
nano irregular_compleja.cpp
cd ~/Workspace_MCEI
g++ -std=c++17 ceros_periodos/main_gsl.cpp -o ceros_gsl -lgsl -lgslcblas -lm
g++ -std=c++17 ceros_periodos/main_compleja_gsl.cpp -o ceros_compleja_gsl -lgsl -lgslcblas -lm
cd ~/Workspace_MCEI
g++ -std=c++17 ceros_periodos/irregular_gsl.cpp -o ceros_gsl -lgsl -lgslcblas -lm
g++ -std=c++17 ceros_periodos/irregular_compleja.cpp -o ceros_compleja_gsl -lgsl -lgslcblas -lm
./ceros_gsl
./ceros_compleja_gsl
ros2 run turtlesim turtlesim_node
ros2 topic pub --once /turtle1/cmd_vel geometry_msgs/Twist '{linear: {x: 2.0}, angular: {z: 1.8}}'
ros2 topic pub /turtle1/cmd_vel geometry_msgs/Twist '{linear: {x: 2.0}, angular: {z: 1.8}}'
ros2 service call /turtle1/set_pen turtlesim/srv/SetPen "{'r': 255, 'g': 0, 'b':0, 'width': 2, 'off': 0}"
ros2 topic pub --once /turtle1/cmd_vel geometry_msgs/Twist '{linear: {x: 2.0}, angular: {z: 1.8}}'
ros2 topic pub /turtle1/cmd_vel geometry_msgs/Twist '{linear: {x: 2.0}, angular: {z: 1.8}}'
ros2 action list
ros2 action info turtlesim/action/RotateAbsolute
ros2 topic pub /turtle1/cmd_vel geometry_msgs/Twist '{linear: {x: 2.0}, angular: {z: 1.8}}'
.ros2 action info turtlesim/action/RotateAbsolute
ros2 action info turtlesim/action/RotateAbsolute
ros2 action info turtlesim/action/rotate_absolute
ros2 action info turtle1/action/rotate_absolute
ros2 action list -t
ros2 action info /turtle1/rotate_absolute
ros2 interface show turtlesim/action/RotateAbsolute
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{'theta': -1.57}" --feedback
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{'theta': -1.57}" 
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{'theta': -6}" 
ros2 action send_goal /turtle1/rotate_absolute turtlesim/action/RotateAbsolute "{'theta': 1}" 
ros2 param list
ros2 param get /turtlesim background_g
ros2 param set /turtlesim background_g 250
ros2 param set /turtlesim background_g 255
ros2 param set /turtlesim background_g 200
ros2 param set /turtlesim background_g 102
ros2 param dump /turtlesim
ros2 param load /package_name file_name.yaml
ros2 run turtlesim turtlesim_node --ros-args --params-file turtlesin.yaml
cd Workspace_RBTC/
ls
terminatis
terminator
clear
sudo apt install ros-iron-rqt*
rqt
cd ros_course_ws/
ros2 pkg create turtle_modes --build-type ament_cmake   --dependencies rclcpp rclcpp_action std_msgs geometry_msgs turtlesim
cd ~/ros2_ws/src/turtle_modes
cd turtle_modes
pwd
mkdir -p srv action
nano srv/SetMode.srv
nano action/Follow3Points.action
nano package.xml
nano CMakeLists.txt
nano turtle_control.cpp
cd ~/Workspace_RBTC/ros_course_ws
colcon build --packages-select turtle_modes
cd ~/Workspace_RBTC/ros_course_ws/turtle_modes
nl -ba package.xml | sed -n '1,120p'
nano package.xml
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
colcon build --packages-select turtle_modes
source install/setup.bash
nl -ba ~/Workspace_RBTC/ros_course_ws/turtle_modes/package.xml | sed -n '1,120p'
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
colcon build --packages-select turtle_modes --cmake-args -DBUILD_TESTING=OFF
source install/setup.bash
nl -ba ~/Workspace_RBTC/ros_course_ws/turtle_modes/CMakeLists.txt | sed -n '1,140p'
cd Workspace_RBTC/
ls
cd ros_course_ws/
ls
cd ~/Workspace_RBTC/ros_course_ws
ls
mv turtle_modes src/
ls
cd src/
ls
rm -rf build install log
cd ~/Workspace_RBTC/ros_course_ws/src
ros2 pkg create turtle_modes_interfaces --build-type ament_cmake
cd turtle_modes_interfaces
mkdir srv action
cd ~/Workspace_RBTC/ros_course_ws/src
ros2 pkg create turtle_modes_interfaces --build-type ament_cmake
cd turtle_modes_interfaces
mkdir srv action
cd ~/Workspace_RBTC/ros_course_ws/src/turtle_modes_interfaces
ls
ls srv
ls action
nano srv/SetMode.srv
nano srv/GetMode.srv
nano action/FollowTrajectory.action
nano CMakeLists.txt
nano package.xml
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
source /opt/ros/$ROS_DISTRO/setup.bash
colcon build --packages-select turtle_modes_interfaces
source install/setup.bash
ros2 interface show turtle_modes_interfaces/srv/SetMode
ros2 interface show turtle_modes_interfaces/action/FollowTrajectory
cd ~/Workspace_RBTC/ros_course_ws/src
ls
cd ~/Workspace_RBTC/ros_course_ws/src/turtle_modes
mkdir -p src
nano src/turtle_mode_controller.cpp
nano CMakeLists.txt
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
source /opt/ros/$ROS_DISTRO/setup.bash
colcon build --symlink-install
source install/setup.bash
cd ~/Workspace_RBTC/ros_course_ws/src/turtle_modes
nano package.xml
nano CMakeLists.txt
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
source /opt/ros/$ROS_DISTRO/setup.bash
colcon build --symlink-install
source install/setup.bash
cd ~/Workspace_RBTC/ros_course_ws/src/turtle_modes
nano package.xml
cd ~/Workspace_RBTC/ros_course_ws
rm -rf build install log
source /opt/ros/$ROS_DISTRO/setup.bash
colcon build --symlink-install
source install/setup.bash
ros2 run turtle_modes turtle_mode_controller
cd ~/Workspace_RBTC/ros_course_ws
source /opt/ros/$ROS_DISTRO/setup.bash
source install/setup.bash
ros2 pkg list | grep turtle_modes
ros2 run turtle_modes turtle_mode_controller
ros2 run turtle_modes turtle_mode_controller
cd install/
cd ..
source ~/Workspace_RBTC/ros_course_ws/install/setup.bash ros2 run turtle_modes turtle_mode_controller
ros2 run turtlesim turtle_teleop_key
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 run turtle_modes turtle_mode_controller
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 0, circle_dir: 0}"
rqt_graph
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 0, circle_dir: 0}"
clear
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 run turtle_modes turtle_mode_controller
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 0, circle_dir: 0}"
ros2 service call /turtle_modes/get_mode turtle_modes_interfaces/srv/GetMode "{}"
source /opt/ros/jazzy/setup.bash
ros2 run turtlesim turtle_teleop_key
[200~ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 1, circle_dir: 1}"
~
clear
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 1, circle_dir: 1}"
clear
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 service type /turtle_modes/set_mode
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 1, circle_dir: 1}"
clear
ros2 service call /turtle_modes/set_mode turtle_modes_interfaces/srv/SetMode "{mode: 2, circle_dir: 0}"
ros2 action send_goal /turtle_modes/follow_trajectory turtle_modes_interfaces/action/FollowTrajectory "{start: true}" --feedback
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 action cancel /turtle_modes/follow_trajectory
clear
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 action cancel /turtle_modes/follow_trajectory
clear
source /opt/ros/jazzy/setup.bash
cd ~/Workspace_RBTC/ros_course_ws
source install/setup.bash
ros2 action send_goal /turtle_modes/follow_trajectory turtle_modes_interfaces/action/FollowTrajectory "{start: true}" --feedback
ros2 service call /turtle_modes/get_mode turtle_modes_interfaces/srv/GetMode "{}"
cd ~/Workspace_RBTC/ros_course_ws
tree -L 3
ls
ls src/turtle_modes
terminator
clear
cd ~/Workspace_RBTC/ros_course_ws
cat > .gitignore << 'EOF'
build/
install/
log/
*.swp
*.swo
.DS_Store
EOF

git init
git add .
git commit -m "Entrega ROS2 parte 2: turtle_modes y turtle_modes_interfaces"
git config --global user.name "Juliana Chaparro Alvarez"
git config --global user.email "julichaparroalvarez@gmail.com"
git config --global --list | grep user
ls src
git rm -r --cached src/examples
git rm -f --cached src/examples
echo "src/examples/" >> .gitignore
git add .
git commit -m "Entrega ROS2 parte 2: turtle_modes y turtle_modes_interfaces"
git branch -M main
git remote add origin https://github.com/julichaparro011/ros2_parte2.git
git push -u origin main
sudo apt update
sudo apt install -y gh
gh auth login
git push -u origin main
gh auth login
cd ~/Workspace_RBTC/ros_course_ws
git push -u origin main
cd ~/Workspace_RBTC/ros_course_ws
git pull --rebase origin main
git push -u origin main
cd Workspace_MCEI/
octave --gui
cd Workspace_RBTC/
sudo apt update
sudo apt install docker.io
sudo systemctl enable docker
sudo systemctl start docker
sudo usermod -aG docker $julichapa11
sudo usermod -aG docker $USER
clear
docker pull universalrobots/ursim_e-series
docker run --rm -it -p 6080:6080 clear
clear
docker run --rm -it -p 6080:6080 -p 30001-30004:30001-30004 -p 29999:29999 --name ursim   universalrobots/ursim_e-series
ifconfig
cd Workspace_RBTC
docker pull universalrobots/ursim_e-series
docker run --rm -it -p 6080:6080 -p 30001-30004:30001-30004 -p 29999:29999 --name ursim   universalrobots/ursim_e-series
ifconfig
sudo apt install net-tools
ifconfig
clear
cd  Workspace_MCEI/
nano proyecto_matrices.cpp
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
./matrices
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
g++ proyecto_matrices.cpp -o matrices
./matrices
nano proyecto_matrices.cpp
cd Workspace_MCEI/
octave -gui
octave --gui
cd Workspace_MCEI/
nano taller.cpp
g++ taller.cpp -o taller
./taller
nano punto3.cpp
g++ punto3.cpp -o punto3
./punto3
octave --gui
nano punto4.cpp
g++ punto4.cpp -o punto4 -I /usr/include/eigen3
./punto4
cd Workspace_MCEI/
ls
octave --gui
python3 --version
python3 -c "import pandas; print(pandas.__version__)"
sudo apt update
sudo apt install python3-pandas
ls
nano extension_taller6.py
python3 extension_taller6.py
g++ --version
nano extension_taller6.cpp
g++ extension_taller6.cpp -o extension_taller6
./extension_taller6
cd Workspace_MCEI/
octave --gui
nano taller_7.py
python3 taller_7.py
nano taller_7.py
python3 taller_7.py
nano taller_7.py
python3 taller_7.py
nano taller_7.py
python3 taller_7.py
close
exit
cd Workspace_RBTC/
ls -lah ~/.ursim/programs
find ~/.ursim/programs -maxdepth 1 -type f
nautilus ~/.ursim/programs
cp ~/.ursim/programs/Programa1_Iniciales.urp ~/Workspace_RBTC/
cp ~/.ursim/programs/Programa1_Iniciales.* ~/Workspace_RBTC/
sudo chown $USER:$USER ~/.ursim/programs/*
ls -lah ~/.ursim/programs
sudo chown $USER:$USER ~/.ursim/programs/*
cd ..
sudo chown $USER:$USER ~/.ursim/programs/*
find ~/.ursim/programs -maxdepth 1 -type f -exec sudo chown $USER:$USER {} \;
cd Workspace_RBTC/
find ~/.ursim/programs -maxdepth 1 -type f -exec sudo chown $USER:$USER {} \;
rm ~/.ursim/programs/programs.UR5
mkdir -p ~/Workspace_RBTC/Respaldo_UR
cp ~/.ursim/programs/Programa1_Iniciales.* ~/Workspace_RBTC/Respaldo_UR/
ls -lah ~/Workspace_RBTC/Respaldo_UR
URCAP_VERSION=1.0.5
curl -L -o ${HOME}/.ursim/urcaps/externalcontrol-${URCAP_VERSION}.jar https://github.com/UniversalRobots/Universal_Robots_ExternalControl_URCap/releases/download/v${URCAP_VERSION}/externalcontrol-${URCAP_VERSION}.jar
docker network create --subnet=192.168.56.0/24 ursim_net
sudo systemctl enable --now docker
sudo systemctl status docker --no-pager
docker run hello-world
docker network create --subnet=192.168.56.0/24 ursim_net
docker pull universalrobots/ursim_e-series
docker run --rm -it   --name ursim   --net ursim_net --ip 192.168.56.101   -p 5900:5900 -p 6080:6080   -v ${HOME}/.ursim/urcaps:/urcaps   -v ${HOME}/.ursim/programs:/ursim/programs   universalrobots/ursim_e-series
docker run --rm -it   --name ursim   --net ursim_net --ip 192.168.56.101   -p 5900:5900 -p 6080:6080   -v ${HOME}/.ursim/urcaps:/urcaps   -v ${HOME}/.ursim/programs:/ursim/programs   universalrobots/ursim_e-series
docker rm -f ursim 2>/dev/null
mkdir -p ~/.ursim/programs
mkdir -p ~/.ursim/urcaps
docker network inspect ursim_net >/dev/null 2>&1 || docker network create --subnet=192.168.56.0/24 ursim_net
docker pull universalrobots/ursim_e-series
docker run --rm -it   --name ursim   --net ursim_net --ip 192.168.56.101   -p 5900:5900 -p 6080:6080   -v ${HOME}/.ursim/programs:/ursim/programs   universalrobots/ursim_e-series
lsb_release -a
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc podman-docker containerd runc | cut -f1)
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
newgrp docker
mkdir -p ${HOME}/.ursim/programs
mkdir -p ${HOME}/.ursim/urcaps
URCAP_VERSION=1.0.5
curl -L -o ${HOME}/.ursim/urcaps/externalcontrol-${URCAP_VERSION}.jar https://github.com/UniversalRobots/Universal_Robots_ExternalControl_URCap/releases/download/v${URCAP_VERSION}/externalcontrol-${URCAP_VERSION}.jar
docker network create --subnet=192.168.56.0/24 ursim_net
cd Workspace_RBTC/
clear
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc podman-docker containerd runc | cut -f1)
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
newgrp docker
docker run hello-world
ping -c 3 192.168.56.101
cd Workspace_RBTC/
ping -c 3 192.168.56.101
source /opt/ros/humble/setup.bash
cd ..
source /opt/ros/humble/setup.bash
cd Workspace_RBTC/
source /opt/ros/jazzy/setup.bash
ros2 --help
which ros2
ros2 pkg list | grep ur_robot_driver
ros2 launch ur_robot_driver ur_control.launch.py ur_type:=ur5e robot_ip:=192.168.56.101 launch_rviz:=false
ros2 pkg list | grep "^ur"
sudo apt update
sudo apt install ros-jazzy-ur
ros2 pkg list | grep ur_robot_driver
ros2 launch ur_robot_driver ur_control.launch.py ur_type:=ur5e robot_ip:=192.168.56.101 launch_rviz:=false
source /opt/ros/jazzy/setup.bash
ros2 pkg list | grep ur_moveit_config
ros2 launch ur_moveit_config ur_moveit.launch.py ur_type:=ur5e launch_rviz:=true
cd Workspace_RBTC/
ls -lah ~/.ursim/programs
find ~/.ursim/programs -type f \( -name "Programa3*" -o -name "*.urp" -o -name "*.installation" -o -name "*.variables" -o -name "*.script" \)
mkdir -p ~/Escritorio/Programas_UR
cp -v ~/.ursim/programs/Programa3_PickAndPlace.* ~/Escritorio/Programas_UR/
cp -v ~/.ursim/programs/default.installation ~/Escritorio/Programas_UR/
cp -v ~/.ursim/programs/default.variables ~/Escritorio/Programas_UR/
ls -lah ~/Escritorio/Programas_UR
mkdir -p ~/Repositorio_UR5e_Taller
cd ~/Repositorio_UR5e_Taller
cp -v ~/.ursim/programs/Programa1_Iniciales.* .
cp -v ~/.ursim/programs/Programa2_ExternalControl.* .
cp -v ~/.ursim/programs/Programa3_PickAndPlace.* .
cp -v ~/.ursim/programs/default.installation .
cp -v ~/.ursim/programs/default.variables .
nano README.md
git init
git add .
git commit -m "Agregar programas UR5e del taller"
git branch -M main
git remote add origin https://github.com/julichaparro011/UR5e-PolyScope-Taller.git
git push -u origin main
cd Workspace_RBTC/
docker rm -f ursim 2>/dev/null
mkdir -p ~/.ursim/programs
mkdir -p ~/.ursim/urcaps
ls -lah ~/.ursim/urcaps
docker run --rm -it   --name ursim   --net ursim_net --ip 192.168.56.101   -p 5900:5900 -p 6080:6080   -v ${HOME}/.ursim/programs:/ursim/programs   -v ${HOME}/.ursim/urcaps:/urcaps   universalrobots/ursim_e-series
docker ps
docker exec -it $CONT find / -type f \( -name "*.urp" -o -name "*.installation" -o -name "*.variables" -o -name "*.script" \) 2>/dev/null
ls -lah ~/.ursim/programs
mkdir -p ~/Escritorio/Programas_UR
cp -v ~/.ursim/programs/Programa1_Iniciales.urp ~/Escritorio/Programas_UR/
cp -v ~/.ursim/programs/Programa2_ExternalControl.urp ~/Escritorio/Programas_UR/
cp -v ~/.ursim/programs/default.installation ~/Escritorio/Programas_UR/
cp -v ~/.ursim/programs/default.variables ~/Escritorio/Programas_UR/
clear
docker run --rm -it --name ursim --net ursim_net --ip 192.168.56.101 -p 5900:5900 -p 6080:6080 -v ${HOME}/.ursim/programs:/ursim/programs -v ${HOME}/.ursim/urcaps:/urcaps universalrobots/ursim_e-series
clear
docker network create --subnet=192.168.56.0/24 ursim_net
docker rm -f ursim
docker run --rm -d --name ursim --net ursim_net --ip 192.168.56.101 -p 5900:5900 -p 6080:6080 -v ${HOME}/.ursim/programs:/ursim/programs -v ${HOME}/.ursim/urcaps:/urcaps universalrobots/ursim_e-series
docker ps
cd Workspace_RBTC/
cd ros_course_ws/
ros2 launch ur5_robotiq_bringup view_rviz_ur_robotiq.launch.py
ls
cd Workspace_RBTC/
ls
cd ros_course_ws/
ls
cd src
ls
git clone https://github.com/DanielPalominoS/ur5_gripper_packages
ls
cd ur5_gripper_packages/
cd ..
colcon build --packages-select ur5_robotiq_bringup
ls
cd src/
ls
cd ur5_gripper_packages/
ls
cd ..
colcon build
source install/setup.bash
ros2 pkg list | grep ur5
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py
cd Workspace_RBTC/
cd ros_course_ws/
source install/setup.bash
ros2 launch ur5_robotiq_bringup view_rviz_ur_robotiq.launch.py
cd Workspace_RBTC/
cd ros_course_ws/
source install/setup.bash
ros2 run xacro xacro.py $(ros2 pkg prefix --share ur5_robotiq_description)/urdf/ur_with_gripper_sim.urdf.xacro > /tmp/robot.urdf
check_urdf /tmp/robot.urdf
ros2 run xacro xacro.py $(ros2 pkg prefix --share ur5_robotiq_description)/urdf/ur_with_gripper_sim.urdf.xacro > /tmp/robot.urdf
cd ~/Workspace_RBTC/ros_course_ws
source /opt/ros/jazzy/setup.bash
source install/setup.bash
xacro $(ros2 pkg prefix --share ur5_robotiq_description)/urdf/ur_with_gripper_sim.urdf.xacro > /tmp/robot.urdf
check_urdf /tmp/robot.urdf
which xacro
cd ~/Workspace_RBTC/ros_course_ws
source /opt/ros/jazzy/setup.bash
source install/setup.bash
ros2 launch ur5_robotiq_bringup view_rviz_ur_robotiq.launch.py
clear
cd Workspace_RBTC/
mkdir -p ~/ur5_ws/src
cd ~/ur5_ws/src
git clone https://github.com/DanielPalominoS/ur5_gripper_packages
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
colcon build
source install/setup.bash
cd ~/ur5_ws/src
ls
find . -maxdepth 2 -type d
cd ~/ur5_ws/src/ur5_gripper_packages
find . -type f | grep -E "launch|\.py$|\.xacro$|\.urdf$"
cd ~/ur5_ws/src/ur5_gripper_packages/ur5_robotiq_bringup
find . -maxdepth 3 -type f
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 pkg executables ur5_robotiq_bringup
ros2 pkg prefix ur5_robotiq_bringup
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup display.launch.py
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup view_rviz_ur_robotiq.launch.py
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 node list
ros2 topic list
ros2 service list | grep controller_manager
ros2 control list_controllers
cd ~/ur5_ws/src/ur5_gripper_packages/ur5_robotiq_bringup
sed -n '1,220p' launch/sim_gz_sgb.launch.py
sed -n '1,220p' launch/view_rviz_ur_robotiq.launch.py
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic echo /robot_description --once
ros2 service list | grep gz
ros2 topic list | grep gz
nano ~/ur5_ws/src/ur5_gripper_packages/ur5_robotiq_bringup/launch/sim_gz_sgb.launch.py
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
colcon build --packages-select ur5_robotiq_bringup
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py
ros2 node list
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic echo /robot_description --once
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 run ros_gz_sim create -topic robot_description -name ur_manual -z 0.1
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic list
ros2 topic list | grep joint
ros2 topic list | grep gripper
ros2 topic info /scaled_joint_trajectory_controller/joint_trajectory
ros2 topic info /gripper_controller/commands
ros2 interface show trajectory_msgs/msg/JointTrajectory
ros2 interface show std_msgs/msg/Float64MultiArray
ros2 topic list | grep joint
ros2 topic list | grep gripper
ros2 topic info /scaled_joint_trajectory_controller/joint_trajectory
ros2 topic info /gripper_controller/commands
sudo apt update
sudo apt install ros-jazzy-ros2controlcli
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_controllers
dpkg -l | grep ros-jazzy-gz-ros2-control
dpkg -l | grep ros-jazzy-ros2-control
dpkg -l | grep ros-jazzy-ros2-controllers
dpkg -l | grep ros-jazzy-controller-manager
sudo apt update
sudo apt install   ros-jazzy-gz-ros2-control   ros-jazzy-ros2-control   ros-jazzy-ros2-controllers   ros-jazzy-controller-manager   ros-jazzy-joint-state-broadcaster   ros-jazzy-joint-trajectory-controller   ros-jazzy-position-controllers   ros-jazzy-ros2controlcli
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
sudo apt update
sudo apt install   ros-jazzy-gz-ros2-control   ros-jazzy-ur-description   ros-jazzy-ur-controllers   ros-jazzy-ros2-control   ros-jazzy-ros2-controllers   ros-jazzy-controller-manager   ros-jazzy-joint-state-broadcaster   ros-jazzy-joint-trajectory-controller   ros-jazzy-position-controllers   ros-jazzy-ros2controlcli
source /opt/ros/jazzy/setup.bash
ros2 pkg list | grep ur_controllers
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 service list | grep controller_manager
ros2 control list_controllers
clear
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 node list | grep controller
ros2 service list | grep controller_manager
ros2 control list_controllers
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /gripper_controller/commands std_msgs/msg/Float64MultiArray "{data: [0.0]}"
ros2 topic pub --once /gripper_controller/commands std_msgs/msg/Float64MultiArray "{data: [0.8]}"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic list | grep gripper
ros2 topic info /gripper_controller/commands
ros2 control list_controllers
mkdir -p ~/ur5_ws/src
cd ~/ur5_ws/src
git clone https://github.com/DanielPalominoS/ur5_gripper_packages
rm -rf ~/ur5_ws/src/ur5_gripper_packages
clear
git clone https://github.com/DanielPalominoS/ur5_gripper_packages
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
colcon build
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup view_rviz_ur_robotiq.launch.py
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 service list | grep controller_manager
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_controllers
ros2 node list | grep controller
grep -iE "error|failed|exception|controller|gz_ros2_control|resource_manager" ~/.ros/log/latest/* 2>/dev/null
ros2 node list
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 4
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [1.2, -0.8, 0.8, -1.2, -1.57, 0.8]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [1.2, -0.8, 0.8, -1.2, -1.57, 0.8]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic echo /joint_states --once
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /gripper_controller/commands std_msgs/msg/Float64MultiArray "{data: [0.8, 0.8]}"
ros2 topic echo /joint_states --once
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 param dump /gripper_controller
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_hardware_interfaces
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic echo /joint_states --once
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /gripper_controller/commands std_msgs/msg/Float64MultiArray "{data: [0.8]}"
ros2 topic echo /joint_states --once
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_controllers
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control load_controller --set-state active gripper_controller
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_controllers
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /gripper_controller/commands std_msgs/msg/Float64MultiArray "{data: [0.8]}"
ros2 topic echo /joint_states --once
clear
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 launch ur5_robotiq_bringup sim_gz_sgb.launch.py launch_rviz:=false
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 control list_controllers
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [-1.2, -1.0, 1.0, -1.0, -1.57, -0.8]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [1.2, -0.8, 0.8, -1.2, -1.57, 0.8]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /scaled_joint_trajectory_controller/joint_trajectory trajectory_msgs/msg/JointTrajectory "
joint_names:
- shoulder_pan_joint
- shoulder_lift_joint
- elbow_joint
- wrist_1_joint
- wrist_2_joint
- wrist_3_joint
points:
- positions: [0.0, -1.57, 1.57, -1.57, -1.57, 0.0]
  velocities: [0.0, 0.0, 0.0, 0.0, 0.0, 0.0]
  time_from_start:
    sec: 5
    nanosec: 0
"
clear
cd ~/ur5_ws/src
ros2 pkg create --build-type ament_python ur5_pick_place
cd ~/ur5_ws/src/ur5_pick_place/ur5_pick_place
touch pick_place_node.py
ls
nano pick_place_node.py
cd ~/ur5_ws/src/ur5_pick_place
nano setup.py
cd ~/ur5_ws
source /opt/ros/jazzy/setup.bash
colcon build --packages-select ur5_pick_place
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 pkg executables ur5_pick_place
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 topic pub --once /digital_input std_msgs/msg/Bool "{data: true}"
source /opt/ros/jazzy/setup.bash
ros2 run moveit_setup_assistant moveit_setup_assistant
clear
source /opt/ros/jazzy/setup.bash
ros2 run moveit_setup_assistant moveit_setup_assistant
clear
source /opt/ros/jazzy/setup.bash
ros2 run moveit_setup_assistant moveit_setup_assistant
clear
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 run moveit_setup_assistant moveit_setup_assistant
clear
source /opt/ros/jazzy/setup.bash
source ~/ur5_ws/install/setup.bash
ros2 run moveit_setup_assistant moveit_setup_assistant
