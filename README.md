# RKO-LIO Experiment Replication

This workspace reproduces an offline RKO-LIO run on the Oxford Spires Keble 02 LiDAR-IMU sequence. It saves the estimated trajectory for comparison with the included ground truth. RKO-LIO itself is provided by an installed ROS 2 package; its source is not part of this workspace.

## Requirements

- Ubuntu 22.04 with ROS 2 Humble.
- The `rko_lio` ROS 2 package installed and available to `ros2 launch`.
- The Keble 02 sequence prepared as a ROS 2 bag at `$HOME/datasets/oxford_spires/keble02_ros2`.
- Python `evo` for trajectory evaluation.

The bag should contain the LiDAR and IMU streams expected by the launch configuration: `/hesai/pandar` and `/alphasense_driver_ros/imu`. The scripts and calibration file use paths relative to `$HOME/lidar-inertial-odometry`; adjust them if this workspace is located elsewhere.

## Run the Experiment

From the workspace root, run the standard configuration:

```bash
bash scripts/run_keble02.sh
```

This sources ROS 2 Humble, launches RKO-LIO in offline mode, reads the bag, and opens RViz with the workspace configuration. The sensor extrinsics are in `config/keble02.yaml`. The run enables trajectory output, local-map publishing, and deskewed-scan publishing.

To run the voxel-size sweep instead, execute each setting separately:

```bash
bash scripts/run_voxel.sh 0.5
bash scripts/run_voxel.sh 1.0
bash scripts/run_voxel.sh 2.0
```

Each sweep run uses the same bag and calibration, disables RViz, and changes only the voxel size. These commands write into the same results directory as the standard run.

## Outputs and Evaluation

RKO-LIO writes a TUM-format estimated trajectory and the effective configuration under `results/`. Standard runs use `keble02_*`; voxel runs use `voxel_<size>_*`. Existing logs and summaries are also kept there. The ground-truth trajectory used for evaluation is `results/gt-tum.txt`.

For example, evaluate the saved run 4 trajectory with `evo`:

```bash
evo_ape tum results/gt-tum.txt results/keble02_4/keble02_tum_4.txt \
	--align --pose_relation trans_part --plot

evo_rpe tum results/gt-tum.txt results/keble02_4/keble02_tum_4.txt \
	--align --pose_relation trans_part --delta 10 --delta_unit m --all_pairs --plot
```

These settings calculate translation error after SE(3) alignment; RPE uses 10 m deltas and all pairs. The saved run-4 evaluation reports APE RMSE of about 0.090 m and RPE RMSE of about 0.107 m. The voxel sweep summary records accuracy and runtime for each tested size. Results can vary with software, hardware, input data, and configuration; each voxel setting in the saved sweep was run once.

## Workspace Guide

- `config/`: Sensor extrinsics and RViz display configuration.
- `scripts/`: Standard run, voxel sweep, and system-information scripts.
- `results/`: Trajectories, run configurations, logs, and evaluation outputs.
- `archive/`: Archived APE/RPE plots.
- `deliverables/`: Presentation, report, and speaker script.
- `requirements.txt`: Environment package snapshot; it is not a standalone ROS installation procedure.
