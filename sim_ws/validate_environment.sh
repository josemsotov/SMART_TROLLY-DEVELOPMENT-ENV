#!/bin/bash
# ROS2 + Gazebo Simulation Environment Validation Script

echo "================================================"
echo "    ROS2 + Gazebo Environment Validation"
echo "================================================"
echo ""

# Color codes
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counter
PASS=0
FAIL=0

# Source ROS2
source /opt/ros/jazzy/setup.bash 2>/dev/null
if [ -f ~/sim_ws/install/setup.bash ]; then
    source ~/sim_ws/install/setup.bash
fi

echo "1. Checking ROS2 Installation..."
if [ -n "$ROS_DISTRO" ]; then
    echo -e "${GREEN}✓${NC} ROS2 $ROS_DISTRO detected"
    ((PASS++))
else
    echo -e "${RED}✗${NC} ROS2 not found"
    ((FAIL++))
fi

echo ""
echo "2. Checking Gazebo Installation..."
if command -v gz &> /dev/null; then
    GZ_VERSION=$(gz sim --version 2>&1 | head -1)
    echo -e "${GREEN}✓${NC} $GZ_VERSION"
    ((PASS++))
else
    echo -e "${RED}✗${NC} Gazebo (gz sim) not found"
    ((FAIL++))
fi

echo ""
echo "3. Checking OpenGL Support..."
if command -v glxinfo &> /dev/null; then
    RENDERER=$(glxinfo | grep "OpenGL renderer" | cut -d: -f2 | xargs)
    if [[ "$RENDERER" == *"llvmpipe"* ]]; then
        echo -e "${YELLOW}⚠${NC} Software rendering: $RENDERER"
        echo "   (Normal for WSL2 without GPU passthrough)"
    else
        echo -e "${GREEN}✓${NC} Hardware acceleration: $RENDERER"
    fi
    ((PASS++))
else
    echo -e "${RED}✗${NC} glxinfo not available"
    ((FAIL++))
fi

echo ""
echo "4. Checking NVIDIA GPU (if available)..."
if command -v nvidia-smi &> /dev/null; then
    GPU_NAME=$(nvidia-smi --query-gpu=name --format=csv,noheader 2>/dev/null)
    if [ -n "$GPU_NAME" ]; then
        echo -e "${GREEN}✓${NC} NVIDIA GPU detected: $GPU_NAME"
    else
        echo -e "${YELLOW}⚠${NC} nvidia-smi found but no GPU detected"
    fi
else
    echo -e "${YELLOW}⚠${NC} NVIDIA drivers not installed (optional)"
fi

echo ""
echo "5. Checking ROS2 Packages..."
PACKAGES=("robot_state_publisher" "xacro" "rviz2" "rqt" "ros_gz_sim")
for pkg in "${PACKAGES[@]}"; do
    if ros2 pkg list 2>/dev/null | grep -q "^$pkg$"; then
        echo -e "${GREEN}✓${NC} $pkg"
        ((PASS++))
    else
        echo -e "${RED}✗${NC} $pkg not found"
        ((FAIL++))
    fi
done

echo ""
echo "6. Checking Simulation Workspace..."
if [ -d ~/sim_ws/src/robot_description ] && \
   [ -d ~/sim_ws/src/robot_gazebo ] && \
   [ -d ~/sim_ws/src/robot_control ]; then
    echo -e "${GREEN}✓${NC} Workspace structure created"
    ((PASS++))
else
    echo -e "${RED}✗${NC} Workspace structure incomplete"
    ((FAIL++))
fi

echo ""
echo "7. Checking World File..."
if [ -f ~/sim_ws/src/robot_gazebo/worlds/optimized.sdf ]; then
    echo -e "${GREEN}✓${NC} Optimized world file exists"
    ((PASS++))
else
    echo -e "${RED}✗${NC} World file not found"
    ((FAIL++))
fi

echo ""
echo "8. Checking Environment Variables..."
if [ -n "$GZ_SIM_RESOURCE_PATH" ]; then
    echo -e "${GREEN}✓${NC} GZ_SIM_RESOURCE_PATH set"
    ((PASS++))
else
    echo -e "${YELLOW}⚠${NC} GZ_SIM_RESOURCE_PATH not set (source ~/.bashrc)"
fi

if [ -n "$ROS_DOMAIN_ID" ]; then
    echo -e "${GREEN}✓${NC} ROS_DOMAIN_ID=$ROS_DOMAIN_ID"
    ((PASS++))
else
    echo -e "${YELLOW}⚠${NC} ROS_DOMAIN_ID not set"
fi

echo ""
echo "9. Checking System Resources..."
CORES=$(nproc)
RAM=$(free -h | grep Mem | awk '{print $2}')
echo -e "${GREEN}✓${NC} CPU Cores: $CORES"
echo -e "${GREEN}✓${NC} Total RAM: $RAM"

echo ""
echo "================================================"
echo "               VALIDATION SUMMARY"
echo "================================================"
echo -e "Tests Passed: ${GREEN}$PASS${NC}"
echo -e "Tests Failed: ${RED}$FAIL${NC}"
echo ""

if [ $FAIL -eq 0 ]; then
    echo -e "${GREEN}✓ All critical tests passed!${NC}"
    echo ""
    echo "Next steps:"
    echo "1. Source the workspace: source ~/sim_ws/install/setup.bash"
    echo "2. Launch Gazebo: ros2 launch robot_gazebo simulation.launch.py"
    echo "3. Launch RViz: ros2 run rviz2 rviz2"
    echo ""
    exit 0
else
    echo -e "${RED}✗ Some tests failed. Review the output above.${NC}"
    echo ""
    exit 1
fi
