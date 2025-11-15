#!/bin/bash

# Spark Cluster Startup Script
# This script starts the Spark master and worker services

echo "Starting Apache Spark Cluster..."

# Start Spark Master
echo "Starting Spark Master..."
start-master.sh

# Wait for master to initialize
sleep 3

# Get hostname for master URL
HOSTNAME=$(hostname)

# Start Spark Worker
echo "Starting Spark Worker..."
start-worker.sh spark://$HOSTNAME:7077

# Display status
echo ""
echo "Spark Cluster Started Successfully!"
echo "Master Web UI: http://localhost:8080"
echo "Worker Web UI: http://localhost:8081"
echo "Master URL: spark://$HOSTNAME:7077"
echo ""
echo "To stop the cluster, run: stop-all.sh"