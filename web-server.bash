#!/bin/bash

echo "Starting Web Server..."
echo "Current user: $(whoami)"
echo "Current directory: $(pwd)"

# Server configuration
PORT=${PORT:-8080}
HOST=${HOST:-0.0.0.0}
DOCUMENT_ROOT=${DOCUMENT_ROOT:-/var/www/html}

echo "Web Server Configuration:"
echo "  Host: $HOST"
echo "  Port: $PORT"
echo "  Document Root: $DOCUMENT_ROOT"

# Create document root if it doesn't exist
mkdir -p $DOCUMENT_ROOT

# Create a simple index.html if it doesn't exist
if [ ! -f "$DOCUMENT_ROOT/index.html" ]; then
    cat > "$DOCUMENT_ROOT/index.html" << EOF
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Docker Web Server</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; background: #f4f4f4; }
        .container { background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #333; }
        .info { background: #e7f3ff; padding: 10px; border-left: 4px solid #2196F3; margin: 10px 0; }
    </style>
</head>
<body>
    <div class="container">
        <h1Docker Web Server</h1>
        <div class="info">
            <strong>Server Status:</strong> Running<br>
            <strong>Time:</strong> $(date)<br>
            <strong>Hostname:</strong> $(hostname)<br>
            <strong>User:</strong> $(whoami)
        </div>
        <p>This is a simple web server running in a Docker container!</p>
        <p>Powered by Python HTTP Server</p>
    </div>
</body>
</html>
EOF
    echo "Created default index.html"
fi

# Function to handle shutdown gracefully
cleanup() {
    echo ""
    echo "Shutting down web server gracefully..."
    exit 0
}

# Set up signal handlers
trap cleanup SIGTERM SIGINT

echo "Starting web server on http://$HOST:$PORT"
echo "Document root: $DOCUMENT_ROOT"
echo "Press Ctrl+C to stop the server"
echo ""

# Change to document root and start Python HTTP server
cd "$DOCUMENT_ROOT"

if command -v python3 &> /dev/null; then
    echo "Using Python 3 HTTP server..."
    python3 -m http.server $PORT --bind $HOST
elif command -v python &> /dev/null; then
    echo "Using Python 2 HTTP server..."
    python -m SimpleHTTPServer $PORT
else
    echo "ERROR: Python not found! Cannot start HTTP server."
    echo "Available commands:"
    which -a python python3 2>/dev/null || echo "No Python interpreters found"
    exit 1
fi
