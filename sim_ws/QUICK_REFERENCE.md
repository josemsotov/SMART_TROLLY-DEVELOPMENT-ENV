# Quick Reference - ROS2 + Gazebo Simulation

## Daily Commands

```bash
# Source workspace
source ~/sim_ws/install/setup.bash

# Launch Gazebo
ros2 launch robot_gazebo simulation.launch.py

# Launch RViz
ros2 run rviz2 rviz2

# Rebuild workspace
cd ~/sim_ws && colcon build --symlink-install

# Validate environment
~/sim_ws/validate_environment.sh
```

## Common ROS2 Commands

```bash
# Topics
ros2 topic list
ros2 topic echo /topic_name
ros2 topic hz /topic_name
ros2 topic info /topic_name

# Nodes
ros2 node list
ros2 node info /node_name

# Services
ros2 service list
ros2 service call /service_name

# Parameters
ros2 param list
ros2 param get /node_name param_name

# TF
ros2 run tf2_tools view_frames
ros2 run tf2_ros tf2_echo frame1 frame2

# Bag files
ros2 bag record /topic1 /topic2
ros2 bag play bagfile.db3
```

## Gazebo Commands

```bash
# Launch Gazebo
gz sim

# Launch with world
gz sim -r world_file.sdf

# List models
gz model list

# Spawn model
gz model spawn -f model.sdf -m model_name

# Get model info
gz model info -m model_name

# Pause/unpause
gz service -s /world/world_name/control --reqtype gz.msgs.WorldControl
```

## Debugging Tools

```bash
# System monitor
htop                    # CPU/RAM
nvidia-smi             # GPU
ros2 doctor --report   # ROS2 diagnostics

# Visualization
rqt_graph              # Node graph
rqt_plot               # Real-time plotting
rqt_robot_steering     # Manual control

# Logs
ros2 wtf               # Check ROS2 setup
gz log                 # Gazebo logs
```

## File Locations

```
Workspace:     ~/sim_ws/
URDFs:         ~/sim_ws/src/robot_description/urdf/
Worlds:        ~/sim_ws/src/robot_gazebo/worlds/
Launch files:  ~/sim_ws/src/robot_gazebo/launch/
Validation:    ~/sim_ws/validate_environment.sh
```

## Environment Variables

```bash
ROS_DISTRO=jazzy
ROS_DOMAIN_ID=0
GZ_VERSION=harmonic
GZ_SIM_RESOURCE_PATH=/opt/ros/jazzy/share:~/sim_ws/src/models
```

## Performance Tips

- Disable shadows in world files
- Lower sensor update rates
- Use gpu_ray instead of ray for LiDAR
- Reduce camera resolution
- Lower physics update rate for faster-than-real-time
- Close unnecessary GUI tools

## WSL2 Optimization

```powershell
# In Windows PowerShell
wsl --shutdown
wsl
```

Edit: `C:\Users\<YourUsername>\.wslconfig`
