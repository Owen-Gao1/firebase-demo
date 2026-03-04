#!/bin/bash

# Default to 'ubuntu' if no image argument is provided
IMAGE=${1:-ubuntu}

echo "Starting an ephemeral $IMAGE container..."
echo "Mounting $PWD to /workspace"

# Run the container:
# --rm  : automatically clean up the container and remove the file system when the container exits
# -i    : interactive mode
# -t    : allocate a pseudo-TTY
# -v    : mount the current directory to /workspace
# -w    : set the working directory inside the container
docker run --rm -it -v "$PWD":/workspace -w /workspace "$IMAGE" /bin/bash || \
docker run --rm -it -v "$PWD":/workspace -w /workspace "$IMAGE" /bin/sh
