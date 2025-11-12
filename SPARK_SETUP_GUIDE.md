# Apache Spark 4.0.1 Setup Guide

This guide documents the complete process of setting up Apache Spark 4.0.1 with Hadoop 3 on Linux.

## Prerequisites

- Linux operating system
- Java 17 or higher installed (Spark 4.0.1 requirement)
- Internet connection for downloading Spark
- Hadoop 3.2+ (if integrating with existing Hadoop - fully compatible with Java 17)

## Step 1: Download Apache Spark

Download the Spark distribution with Hadoop 3 support:

```bash
wget https://dlcdn.apache.org/spark/spark-4.0.1/spark-4.0.1-bin-hadoop3.tgz
```

**Download Details:**
- File size: 523.52M (548,955,321 bytes)
- Download time: ~6 minutes (depending on connection speed)
- Average speed: 1.43 MB/s

## Step 2: Extract the Archive

Extract the downloaded tar.gz file:

```bash
tar -xzf spark-4.0.1-bin-hadoop3.tgz
```

## Step 3: Move to Installation Directory

Create installation directory and move Spark files:

```bash
sudo mkdir /usr/local/spark
sudo mv spark-4.0.1-bin-hadoop3/* /usr/local/spark
```

## Step 4: Set Environment Variables

Add Spark to your environment by editing your shell profile:

```bash
vim ~/.bashrc
```

Add the following lines to the end of the file:

```bash
# Set Spark environment variables
export SPARK_HOME=/usr/local/spark
export PATH=$PATH:$SPARK_HOME/bin:$SPARK_HOME/sbin
```

Then reload the environment:

```bash
source ~/.bashrc
```

## Step 5: Verify Java Installation

Ensure Java is installed and accessible:

```bash
java -version
```

If Java is not installed or you need Java 17+, install it:

```bash
sudo apt update
sudo apt install openjdk-17-jdk
```

Verify Java 17 is the default:

```bash
sudo update-alternatives --config java
```

## Step 6: Configure Spark

Create logs and work directories with proper permissions:

```bash
sudo mkdir /usr/local/spark/logs
sudo mkdir /usr/local/spark/work
sudo chmod -R 777 /usr/local/spark/logs/
sudo chmod -R 777 /usr/local/spark/work/
```

Create Spark environment configuration:

```bash
cp $SPARK_HOME/conf/spark-env.sh.template $SPARK_HOME/conf/spark-env.sh
vim $SPARK_HOME/conf/spark-env.sh
```

Add the following configuration to spark-env.sh:

```bash
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
export HADOOP_HOME=/usr/local/hadoop
export HADOOP_CONF_DIR=$HADOOP_HOME/etc/hadoop
export SPARK_LOG_DIR=/usr/local/spark/logs
export PATH=$PATH:$HADOOP_HOME/bin:$HADOOP_HOME/sbin
```

Optionally, create spark-defaults.conf:

```bash
cp $SPARK_HOME/conf/spark-defaults.conf.template $SPARK_HOME/conf/spark-defaults.conf
```

## Step 7: Test Installation

Test Spark installation:

```bash
# Start Spark shell
spark-shell
```

**Expected Output:**
- Spark ASCII logo
- Version: 4.0.1
- Scala version: 2.13.16
- Java version: OpenJDK 64-Bit Server VM, Java 17
- Web UI available at: http://[your-ip]:4040
- Spark context and session ready

**Common Warnings (Normal):**
- `WARNING: Using incubator modules: jdk.incubator.vector`
- `WARN NativeCodeLoader: Unable to load native-hadoop library`
- Hostname resolution warnings

Other test commands:

```bash
# Test with Python
pyspark

# Run example application (SparkPi) - Local mode
spark-submit --class org.apache.spark.examples.SparkPi \
    $SPARK_HOME/examples/jars/spark-examples_2.13-4.0.1.jar 10

# Run on cluster mode (after starting master and worker)
spark-submit --master spark://datastream:7077 \
    --class org.apache.spark.examples.SparkPi \
    $SPARK_HOME/examples/jars/spark-examples_2.13-4.0.1.jar 10

# Exit Spark shell
scala> :quit
```

## Step 8: Start Spark Services (Optional)

### Option 1: Use the Startup Script (Recommended)

```bash
# Make script executable (first time only)
chmod +x start-spark-cluster.sh

# Start the cluster
./start-spark-cluster.sh
```

### Option 2: Manual Startup

Start Spark master and worker nodes manually:

```bash
# Start master
start-master.sh

# Start worker (replace with actual master URL)
start-worker.sh spark://datastream:7077
```

Access Spark Master Web UI at: http://localhost:8080

**Expected Output:**
- Master starts with logging to `/usr/local/spark/logs/spark-[user]-org.apache.spark.deploy.master.Master-1-[hostname].out`
- Master Web UI available on port 8080: http://localhost:8080
- Master URL: `spark://[hostname]:7077`
- Worker connects successfully with available cores and RAM
- Worker Web UI available on port 8081: http://localhost:8081
- Worker registers with master and shows "Successfully registered with master"

## Cleanup

Remove the downloaded archive after successful installation:

```bash
rm spark-4.0.1-bin-hadoop3.tgz
```

## Troubleshooting

### Common Issues:

1. **Permission denied**: Use `sudo` for system-wide installation
2. **Java version error**: Spark 4.0.1 requires Java 17+. Install with `sudo apt install openjdk-17-jdk`
3. **Java not found**: Ensure JAVA_HOME is correctly set to Java 17 path
4. **Port conflicts**: Check if ports 8080, 7077 are available
5. **Worker fails to start**: Create work directory with `sudo mkdir /usr/local/spark/work && sudo chmod -R 777 /usr/local/spark/work/`

### Worker Permission Error:

If worker fails with `AccessDeniedException: /usr/local/spark/work`:

```bash
# Create work directory with proper permissions
sudo mkdir /usr/local/spark/work
sudo chmod -R 777 /usr/local/spark/work/

# Restart worker
start-worker.sh spark://datastream:7077
```

### Java Version Compatibility Error:

If you see `UnsupportedClassVersionError` with class file version 61.0:

```bash
# Install Java 17
sudo apt install openjdk-17-jdk

# Update JAVA_HOME in spark-env.sh
export JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64

# Set as default Java version
sudo update-alternatives --config java
```

### Useful Commands:

```bash
# Check Spark version
spark-submit --version

# Stop all Spark services
stop-all.sh

# Check running Spark processes
jps
```

## Next Steps

- Configure cluster settings in `spark-defaults.conf`
- Set up additional workers for cluster mode
- Install additional dependencies (e.g., Hadoop, Hive)
- Configure security settings for production use

## Installation Verification

✅ **Successfully Completed Steps:**
1. Downloaded Spark 4.0.1 (523.52M)
2. Extracted and installed to `/usr/local/spark`
3. Configured environment variables
4. Upgraded to Java 17
5. Created logs directory with permissions
6. Configured spark-env.sh with Hadoop integration
7. **Spark shell launched successfully**
8. **SparkPi example executed successfully** - calculated Pi ≈ 3.142363142363142
9. **Spark master started successfully** - logging to `/usr/local/spark/logs/`
10. **Spark worker connected successfully** - 12 cores, 14.5 GiB RAM, Web UI on port 8081
11. **Cluster job execution verified** - SparkPi ran on distributed cluster (Pi ≈ 3.1397671397671396)

**System Configuration:**
- Spark Version: 4.0.1
- Scala Version: 2.13.16
- Java Version: OpenJDK 17.0.16
- Hadoop Integration: 3.4.2 compatible
- Web UI: http://[your-ip]:4040

---

**Installation completed successfully!**