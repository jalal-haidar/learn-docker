#!/bin/bash

echo "Starting Docker Server..."
echo "Current user: $(whoami)"
echo "Current directory: $(pwd)"
echo "Server PID: $$"

# Server configuration
PORT=${PORT:-8080}
HOST=${HOST:-0.0.0.0}

echo "Server will listen on ${HOST}:${PORT}"

# Function to handle shutdown gracefully
cleanup() {
    echo "Shutting down server gracefully..."
    exit 0
}

# Set up signal handlers
trap cleanup SIGTERM SIGINT

# Simple HTTP server using netcat or a basic service
if command -v python3 &> /dev/null; then
    echo "Starting Python HTTP server..."
    python3 -m http.server $PORT --bind $HOST
elif command -v nc &> /dev/null; then
    echo "Starting basic echo server with netcat..."
    while true; do
        echo -e "HTTP/1.1 200 OK\r\n\r\nHello from Docker Server at $(date)" | nc -l -p $PORT
    done
else
    echo "No suitable server found. Starting infinite loop..."
    while true; do
        echo "Server running... $(date)"
        sleep 30
    done
fi
