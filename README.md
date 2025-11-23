# PX4 ROS 2 Containers

A small collection of container files to run **PX4** alongside **ROS2** for development, testing, and CI.  

Aim to be used inside a companion computer to avoid building the image locally.

## What’s Inside

These containers come preconfigured with:

- **ROS2**   
- **Micro XRCE-DDS Agent**  
- **PX4 msgs**  

Files included in this repo:

- **`Dockerfile`** — builds the PX4/ROS 2 image with Micro XRCE-DDS Agent and PX4 msgs installed  
- **`docker-compose.yml`** — example composition for running PX4 and ROS 2 services together  

## Requirements

- Linux host with **Docker** and **docker-compose** installed  
- PX4 firmware (running on autopilot hardware or SITL) to connect with the containerized ROS 2 environment  

## Quick Start

```bash
# build image
docker build -t px4-ros2-containers .

# or start with docker-compose
docker compose up --build -d
