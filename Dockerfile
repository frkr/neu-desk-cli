# Use a base image with Node.js and build tools
FROM node:20-bookworm-slim

# Install system dependencies for Neutralinojs and Xvfb (for headless display)
RUN apt-get update && apt-get install -y \
    libwebkit2gtk-4.0-37 \
    libgtk-3-0 \
    libnm0 \
    libnss3 \
    libdbus-glib-1-2 \
    xvfb \
    curl \
    unzip \
    build-essential \
    python3 \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

# Install Neutralinojs CLI globally
RUN npm install -g @neutralinojs/neu

# Set working directory
WORKDIR /app

# Copy package files and install dependencies
COPY package*.json ./
RUN npm install

# Copy the rest of the application
COPY . .

# Build the frontend and the Neutralino application
RUN npm run build:vite && neu build --release

# Ensure binaries are executable
RUN chmod +x ./dist/neu-desk-cli/neu-desk-cli-linux_*

# Command to run the CLI mode using xvfb-run
# Detect architecture and run the corresponding binary
ENTRYPOINT ["/bin/bash", "-c", "ARCH=$(uname -m); if [ \"$ARCH\" = \"x86_64\" ]; then BIN=\"linux_x64\"; elif [ \"$ARCH\" = \"aarch64\" ]; then BIN=\"linux_arm64\"; else BIN=\"linux_armhf\"; fi; xvfb-run --server-args='-screen 0 1024x768x24' ./dist/neu-desk-cli/neu-desk-cli-$BIN -- --run"]
