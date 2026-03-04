# Use the official Ubuntu 24.04 LTS image as a base
FROM ubuntu:24.04

# Prevent interactive prompts from blocking the build process
ENV DEBIAN_FRONTEND=noninteractive

# Update package lists, install curl, and set up Node.js 20
RUN apt-get update && \
    apt-get install -y curl ca-certificates bash && \
    # Fetch and execute the NodeSource setup script for Node 20 LTS
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    # Install Node.js (which includes npm automatically)
    apt-get install -y nodejs && \
    # Clean up the apt cache to keep the image size down
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set the working directory inside the container
WORKDIR /app

# Install the Firebase CLI globally using npm
RUN npm install -g firebase-tools

# Expose the standard port for Firebase Hosting
EXPOSE 5000

# Open an interactive bash shell by default
CMD ["/bin/bash"]
