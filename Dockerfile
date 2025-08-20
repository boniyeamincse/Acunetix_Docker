FROM ubuntu:22.04

# Set environment variables
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN apt-get update && apt-get install -y \
    libxrender1 \
    libfontconfig1 \
    libxext6 \
    libx11-6 \
    libxcb1 \
    libxau6 \
    libxdmcp6 \
    libjpeg-turbo8 \
    libpng16-16 \
    zlib1g \
    libgssapi-krb5-2 \
    libssl-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy application files
COPY . /app

# Set working directory
WORKDIR /app

# Make install script executable
RUN chmod +x install.sh

# Run installation script
RUN ./install.sh

# Expose port
EXPOSE 3443

# Set entrypoint
ENTRYPOINT ["/home/acunetix/acunetix/start.sh"]

