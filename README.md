# Apache Spark 4.0.1 Setup Guide

Complete setup guide and scripts for installing Apache Spark 4.0.1 with Hadoop 3 on Linux.

## Quick Start

1. Clone this repository
2. Follow the [detailed setup guide](SPARK_SETUP_GUIDE.md)
3. Use the provided startup script: `./start-spark-cluster.sh`

## What's Included

- **SPARK_SETUP_GUIDE.md**: Complete step-by-step installation guide
- **start-spark-cluster.sh**: Automated cluster startup script
- **spark-cluster.service**: Systemd service for automatic startup
- **SERVICE_SETUP.md**: Service installation and management guide

## Requirements

- Linux operating system
- Java 17 or higher
- Internet connection for downloading Spark

## Features

✅ Spark 4.0.1 with Hadoop 3 integration  
✅ Java 17 compatibility  
✅ Automated cluster startup  
✅ Systemd service for auto-start on boot  
✅ Web UI access (ports 8080, 8081)  
✅ Verified with SparkPi examples  

## Quick Commands

```bash
# Start cluster
./start-spark-cluster.sh

# Test installation
spark-shell

# Run example
spark-submit --class org.apache.spark.examples.SparkPi \
    $SPARK_HOME/examples/jars/spark-examples_2.13-4.0.1.jar 10

# Stop cluster
stop-all.sh
```

## Documentation

- [SPARK_SETUP_GUIDE.md](SPARK_SETUP_GUIDE.md) - Complete installation guide
- [SERVICE_SETUP.md](SERVICE_SETUP.md) - Systemd service setup and management

## Service Management

```bash
# Enable auto-start on boot
sudo systemctl enable spark-cluster.service

# Start/stop service
sudo systemctl start spark-cluster.service
sudo systemctl stop spark-cluster.service

# Check status
sudo systemctl status spark-cluster.service
```