#!/bin/bash
# /entrypoint.sh
set -e

source /opt/ros/humble/setup.bash

# Trap SIGTERM and forward it
_term() {
    echo "Caught SIGTERM, shutting down..."
    kill -TERM "$child" 2>/dev/null
}
trap _term SIGTERM

# Run the command passed to the container
exec "$@"
