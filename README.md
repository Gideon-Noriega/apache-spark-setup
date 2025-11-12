# Apache Spark 4.0.1 Setup Guide

Complete setup guide and scripts for installing Apache Spark 4.0.1 with Hadoop 3 on Linux.

## Quick Start

1. Clone this repository
2. Follow the [detailed setup guide](SPARK_SETUP_GUIDE.md)
3. Use the provided startup script: `./start-spark-cluster.sh`

## What's Included

- **SPARK_SETUP_GUIDE.md**: Complete step-by-step installation guide
- **start-spark-cluster.sh**: Automated cluster startup script

## Requirements

- Linux operating system
- Java 17 or higher
- Internet connection for downloading Spark

## Features

✅ Spark 4.0.1 with Hadoop 3 integration  
✅ Java 17 compatibility  
✅ Automated cluster startup  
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

## Support

For detailed installation instructions, troubleshooting, and configuration options, see [SPARK_SETUP_GUIDE.md](SPARK_SETUP_GUIDE.md).