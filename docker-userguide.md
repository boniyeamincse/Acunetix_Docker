# Acunetix Docker User Guide

This guide explains how to build and run the Acunetix Docker image.

## Prerequisites

Before you begin, make sure you have Docker installed and running on your system.

## Configuration

Before building the Docker image, you need to configure the `install.sh` script with your Acunetix license key and user information. Open the `install.sh` file and replace the placeholder values for `LICENSE_KEY`, `USER_EMAIL`, and `USER_PASSWORD` with your actual license key, email, and a strong password.

## Building the Docker Image

To build the Docker image, open a terminal in the directory that contains the `Dockerfile` and the rest of the Acunetix files, and run the following command:

```bash
docker build -t acunetix .
```

This command will build the Docker image with the tag `acunetix`. The `.` at the end of the command tells Docker to look for the `Dockerfile` in the current directory.

## Running the Docker Container

Once the image is built, you can run it as a container with the following command:

```bash
docker run -it -p 3443:3443 --name acunetix-container acunetix
```

This command will start a new container named `acunetix-container` from the `acunetix` image. It will also map port `3443` of the container to port `3443` on your host machine, so you can access the Acunetix web interface.

## Accessing the Acunetix Web Interface

Once the container is running, you can access the Acunetix web interface by opening a web browser and navigating to `https://localhost:3443`.

## Data Persistence

This Docker setup does not persist data. If you remove the container, all your scan data will be lost. To persist data, you should use Docker volumes to mount the `/home/acunetix/.acunetix` directory to a directory on your host machine.
