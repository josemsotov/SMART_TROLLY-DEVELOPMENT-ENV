# ROS2 + Gazebo Simulation Environment - Setup Complete ✓

## Environment Summary

**System:** Ubuntu 24.04 LTS (WSL2)  
**ROS2:** Jazzy  
**Gazebo:** Sim 8.10.0  
**Workspace:** ~/sim_ws  
**CPU Cores:** 16  
**RAM:** 31 GB  
**GPU:** NVIDIA Quadro T2000 (CUDA available, OpenGL via llvmpipe)

---

## What Was Installed

### Core Packages
- ✓ Gazebo Sim 8.10.0 (new Gazebo)
- ✓ ros_gz_sim (ROS2-Gazebo integration)
- ✓ ros2_control + ros2_controllers
- ✓ gz-ros2-control
- ✓ RViz2
- ✓ rqt and rqt-common-plugins
- ✓ xacro, robot_state_publisher, joint_state_publisher
- ✓ tf2-tools

### Workspace Structure Created

```
~/sim_ws/
├── src/
│   ├── robot_description/          # Robot URDF/xacro files
│   │   ├── urdf/
│   │   │   └── test_robot.urdf    # Example robot
│   │   ├── meshes/
│   │   ├── config/
│   │   └── launch/
│   ├── robot_gazebo/               # Gazebo simulation
│   │   ├── launch/
│   │   │   └── simulation.launch.py
│   │   ├── worlds/
│   │   │   └── optimized.sdf      # Optimized world file
│   │   └── config/
│   ├── robot_control/              # Robot controllers
│   │   ├── config/
│   │   └── launch/
│   └── models/                     # Shared Gazebo models
├── build/
├── install/
└── log/
```

---

## Environment Configuration

All environment variables have been added to `~/.bashrc`:

```bash
# ROS2 Jazzy
source /opt/ros/jazzy/setup.bash

# Gazebo paths
export GZ_VERSION=harmonic
export GZ_SIM_RESOURCE_PATH=/opt/ros/jazzy/share:${HOME}/sim_ws/src/models

# GPU acceleration
export LIBGL_ALWAYS_SOFTWARE=0
export DISPLAY=:0

# DDS configuration
export RMW_IMPLEMENTATION=rmw_fastrtps_cpp
export ROS_DOMAIN_ID=0

# Workspace overlay
source ~/sim_ws/install/setup.bash
```

**To apply:** `source ~/.bashrc`

---

## Quick Start Commands

### 1. Source Workspace
```bash
source ~/sim_ws/install/setup.bash
```

### 2. Launch Gazebo Simulation
```bash
ros2 launch robot_gazebo simulation.launch.py
```

### 3. Launch RViz (in another terminal)
```bash
ros2 run rviz2 rviz2
```

### 4. List ROS2 Topics
```bash
ros2 topic list
```

### 5. Monitor Clock Topic
```bash
ros2 topic hz /clock
```

---

## Validation Results

All tests passed! ✓

- ✓ ROS2 Jazzy installed and working
- ✓ Gazebo Sim 8.10.0 installed
- ✓ OpenGL available (software rendering via llvmpipe)
- ✓ NVIDIA Quadro T2000 detected (CUDA workloads)
- ✓ All required ROS2 packages installed
- ✓ Workspace structure created
- ✓ Optimized world file created
- ✓ Environment variables configured
- ✓ 16 CPU cores, 31GB RAM available

**To re-run validation:**
```bash
~/sim_ws/validate_environment.sh
```

---

## Performance Notes

### GPU Status
- **NVIDIA GPU:** Quadro T2000 detected via nvidia-smi
- **OpenGL:** Software rendering (llvmpipe) - normal for WSL2
- **Simulation:** Will use CPU for rendering, GPU available for CUDA

### WSL2 Configuration
A template `.wslconfig` file has been created at:
```
~/sim_ws/.wslconfig_template
```

**To optimize WSL2:**
1. Copy template to Windows: `C:\Users\<YourUsername>\.wslconfig`
2. Edit values based on your host system
3. Restart WSL2: `wsl --shutdown` (in PowerShell)

Current allocation is good (16 cores, 31GB RAM).

---

## Common Workflows

### Daily Development
```bash
# Terminal 1: Launch simulation
cd ~/sim_ws
source install/setup.bash
ros2 launch robot_gazebo simulation.launch.py

# Terminal 2: Launch visualization
ros2 run rviz2 rviz2

# Terminal 3: Monitor/control
ros2 topic list
ros2 topic echo /clock
rqt_graph
```

### Build After Changes
```bash
cd ~/sim_ws
colcon build --symlink-install
source install/setup.bash
```

### Debugging Tools
```bash
# View TF tree
ros2 run tf2_tools view_frames
evince frames_*.pdf

# Check transform
ros2 run tf2_ros tf2_echo base_link laser_frame

# Monitor topic rate
ros2 topic hz /scan

# Record bag file
ros2 bag record -a

# System monitor
htop              # CPU/RAM
nvidia-smi        # GPU
```

---

## Next Steps

### 1. Test Gazebo Launch
```bash
source ~/sim_ws/install/setup.bash
ros2 launch robot_gazebo simulation.launch.py
```
This will launch an empty optimized world.

### 2. Create Your Robot Description
Edit or create your robot URDF in:
```
~/sim_ws/src/robot_description/urdf/
```

Example test robot is already at:
```
~/sim_ws/src/robot_description/urdf/test_robot.urdf
```

### 3. Spawn Robot in Simulation
```bash
# Launch Gazebo
ros2 launch robot_gazebo simulation.launch.py

# In another terminal, spawn robot
ros2 run ros_gz_sim create -file ~/sim_ws/src/robot_description/urdf/test_robot.urdf -name my_robot -x 0 -y 0 -z 0.5
```

### 4. Add Sensors
Common Gazebo sensor plugins:
- Camera: `gz-sim-camera-system`
- LiDAR: `gz-sim-sensors-system` with gpu_lidar
- IMU: `gz-sim-imu-system`

### 5. Integrate ros2_control
Add ros2_control tags to your URDF and configure controllers in:
```
~/sim_ws/src/robot_control/config/
```

---

## Troubleshooting

### Gazebo doesn't launch
```bash
# Clear Gazebo cache
rm -rf ~/.gz/

# Check for errors
gz sim --verbose
```

### ROS2 topics not visible
```bash
# Check ROS_DOMAIN_ID
echo $ROS_DOMAIN_ID

# Use ros2 doctor
ros2 doctor --report
```

### Poor performance
1. Reduce `real_time_update_rate` in world file
2. Disable shadows in world file
3. Lower sensor update rates
4. Close unnecessary GUI tools

### Package not found after build
```bash
# Source workspace
source ~/sim_ws/install/setup.bash

# Verify package
ros2 pkg list | grep robot
```

---

## Important Files Created

| File | Purpose |
|------|---------|
| `~/sim_ws/` | Main simulation workspace |
| `~/sim_ws/validate_environment.sh` | Validation test script |
| `~/sim_ws/.wslconfig_template` | WSL2 configuration template |
| `~/sim_ws/src/robot_gazebo/worlds/optimized.sdf` | Optimized world file |
| `~/sim_ws/src/robot_gazebo/launch/simulation.launch.py` | Gazebo launch file |
| `~/sim_ws/src/robot_description/urdf/test_robot.urdf` | Example robot URDF |
| `~/.bashrc` | Updated with ROS2 + Gazebo environment |
| `/home/josemsotov/WS_V2/GAZEBO_SIMULATION_SETUP.md` | Complete setup guide |

---

## Documentation References

- **ROS2 Documentation:** https://docs.ros.org/en/jazzy/
- **Gazebo Docs:** https://gazebosim.org/docs/harmonic/
- **ros2_control:** https://control.ros.org/jazzy/
- **ROS2 + Gazebo:** https://github.com/gazebosim/ros_gz

---

## Summary

✓ **Complete ROS2 + Gazebo simulation environment is ready!**

Your system is now configured for robot simulation with:
- ROS2 Jazzy with all essential packages
- Gazebo Sim 8.10.0 with optimized settings
- Structured workspace for development
- Example robot and world files
- Validation and debugging tools

**Start simulating:** 
```bash
source ~/sim_ws/install/setup.bash
ros2 launch robot_gazebo simulation.launch.py
```

Enjoy building and testing your robots! 🤖
