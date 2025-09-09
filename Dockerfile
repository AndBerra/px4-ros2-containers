# ========================
# Minimal PX4 ROS 2 Micro XRCE-DDS Agent Deploy
# ========================
ARG ROS_DISTRO=humble
ARG PX4_MSGS_DISTRO=release/1.16
FROM ros:${ROS_DISTRO}-ros-core

# Re-declare ARG after FROM
ARG ROS_DISTRO=humble
ARG PX4_MSGS_DISTRO

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    LC_ALL=en_US.UTF-8

# Install only what's needed to build and run the agent
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        build-essential \
        cmake \
        git \
        libasio-dev \
        libtinyxml2-dev \
        locales && \
    locale-gen en_US.UTF-8 && \
    rm -rf /var/lib/apt/lists/*

# Build and install Micro XRCE-DDS Agent
WORKDIR /tmp
RUN git clone --depth 1 https://github.com/eProsima/Micro-XRCE-DDS-Agent.git && \
    cd Micro-XRCE-DDS-Agent && \
    mkdir build && cd build && \
    cmake .. && \
    make -j$(nproc) && \
    make install && \
    ldconfig && \
    cd / && rm -rf /tmp/Micro-XRCE-DDS-Agent

# Optional: PX4 ROS 2 message definitions
WORKDIR /root/ros2_ws/src
RUN git clone -b ${PX4_MSGS_DISTRO} --depth 1 https://github.com/PX4/px4_msgs.git
WORKDIR /root/ros2_ws
RUN . /opt/ros/${ROS_DISTRO}/setup.sh && \
    apt-get update && apt-get install -y python3-colcon-common-extensions && \
    colcon build && \
    rm -rf /var/lib/apt/lists/*

# Source ROS and workspace in bashrc
RUN echo "source /opt/ros/${ROS_DISTRO}/setup.bash" >> /root/.bashrc && \
    echo "source /root/ros2_ws/install/setup.bash" >> /root/.bashrc

# Default command
# ENTRYPOINT ["MicroXRCEAgent", "udp4", "-p", "8888"]