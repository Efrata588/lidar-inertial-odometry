#!/bin/bash
source /opt/ros/humble/setup.bash
ros2 launch rko_lio odometry.launch.py \
  autodetect:=false mode:=offline \
  bag_path:=$HOME/datasets/oxford_spires/keble02_ros2 \
  lidar_topic:=/hesai/pandar \
  imu_topic:=/alphasense_driver_ros/imu \
  base_frame:=base \
  config_file:=$HOME/lidar-inertial-odometry/config/keble02.yaml \
  dump_results:=true \
  results_dir:=$HOME/lidar-inertial-odometry/results \
  run_name:=keble02 \
  rviz:=true rviz_config_file:=$HOME/lidar-inertial-odometry/config/keble02.rviz \
  publish_local_map:=true \
  publish_deskewed_scan:=true
