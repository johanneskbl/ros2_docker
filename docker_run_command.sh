#!/usr/bin/env bash
# -----------------------------------------------------------------------------
# Script to launch the ROS2 Humble Docker container with GPU and X11 GUI support
# -----------------------------------------------------------------------------

# Exit on any error
set -e

# 1) Allow root in container to connect to the host X server
xhost +local:root

# 2) Run the container
sudo docker run -itd \
	--name ros2_container \
	-v $HOME/ros:/ros \
	--network host \
	--gpus all \
	-e DISPLAY=$DISPLAY \
	-e XAUTHORITY=/root/.Xauthority \
	--cap-add=SYS_PTRACE \
	-v /tmp/.X11-unix:/tmp/.X11-unix \
	-v $HOME/.Xauthority:/root/.Xauthority:ro \
	ros2:latest "$@"
