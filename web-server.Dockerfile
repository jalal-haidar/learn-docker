# Use Ubuntu as base image
FROM ubuntu:latest

# Set maintainer label
LABEL maintainer="Jalal Haidar <jalal99.dev@gmail.com>"
LABEL description="Simple Docker Web Server"

# Set environment variables
ENV PORT=8080
ENV HOST=0.0.0.0
ENV DOCUMENT_ROOT=/var/www/html

# Use root user for installation
USER root

# Update package list and install required packages
RUN apt-get update && \
    apt-get install -y \
    python3 \
    python3-pip \
    curl \
    wget \
    bash \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Create web directory
RUN mkdir -p /var/www/html

# Copy web server script
COPY ./web-server.bash /usr/local/bin/web-server.bash

# Make the script executable
RUN chmod +x /usr/local/bin/web-server.bash

# Create a non-root user for security
RUN useradd -m -s /bin/bash webuser && \
    chown -R webuser:webuser /var/www/html

# Switch to non-root user
USER webuser

# Expose the port
EXPOSE 8080

# Health check to ensure the server is running
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:8080/ || exit 1

# Set working directory
WORKDIR /var/www/html

# Start the web server
ENTRYPOINT ["/usr/local/bin/web-server.bash"]
