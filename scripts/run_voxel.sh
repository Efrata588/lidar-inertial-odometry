#!/usr/bin/env bash
set -e

if [[ $# -ne 1 ]]; then
  echo "Usage: bash scripts/run_voxel.sh <0.5|1.0|2.0>" >&2
  exit 2
fi

case "$1" in
  0.5|1.0|2.0) ;;
  *)
    echo "Voxel size must be 0.5, 1.0, or 2.0" >&2
    exit 2
    ;;
esac

source /opt/ros/humble/setup.bash
ros2 launch rko_lio odometry.launch.py \
  autodetect:=false mode:=offline \
  bag_path:="$HOME/datasets/oxford_spires/keble02_ros2" \
  lidar_topic:=/hesai/pandar \
  imu_topic:=/alphasense_driver_ros/imu \
  base_frame:=base \
  config_file:="$HOME/lidar-inertial-odometry/config/keble02.yaml" \
  dump_results:=true \
  results_dir:="$HOME/lidar-inertial-odometry/results" \
  run_name:="voxel_${1}" \
  voxel_size:="${1}" \
  rviz:=false
