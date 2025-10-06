#!/bin/bash

echo "Hello from Docker container!"
echo "Current user: $(whoami)"
echo "Current directory: $(pwd)"
echo "Available commands:"
which curl
which bash

# Keep container running or execute any passed arguments
if [ $# -eq 0 ]; then
    echo "No arguments provided. Starting interactive bash..."
    exec /bin/bash
else
    echo "Executing: $@"
    exec "$@"
fi
