# Spark Cluster Service Setup

This guide explains how to set up the Spark cluster as a systemd service that automatically starts on boot.

## Service Installation

1. **Copy the service file:**
   ```bash
   sudo cp spark-cluster.service /etc/systemd/system/
   ```

2. **Reload systemd and enable the service:**
   ```bash
   sudo systemctl daemon-reload
   sudo systemctl enable spark-cluster.service
   ```

## Service Management

### Start the service:
```bash
sudo systemctl start spark-cluster.service
```

### Stop the service:
```bash
sudo systemctl stop spark-cluster.service
```

### Check service status:
```bash
sudo systemctl status spark-cluster.service
```

### View service logs:
```bash
sudo journalctl -u spark-cluster.service -f
```

## Service Configuration

The service file (`spark-cluster.service`) includes:

- **Type**: `oneshot` with `RemainAfterExit=yes` for proper daemon behavior
- **User/Group**: Runs as `gkipsang` user
- **Environment**: Sets `SPARK_HOME` and `PATH` variables
- **ExecStart**: Starts Spark master
- **ExecStartPost**: Waits 3 seconds, then starts worker with dynamic hostname
- **ExecStop**: Stops all Spark services

## Verification

After enabling the service, verify it works:

1. **Check if enabled:**
   ```bash
   sudo systemctl is-enabled spark-cluster.service
   ```

2. **Test startup:**
   ```bash
   sudo systemctl start spark-cluster.service
   sudo systemctl status spark-cluster.service
   ```

3. **Verify web interfaces:**
   - Master UI: http://localhost:8080
   - Worker UI: http://localhost:8081

## Troubleshooting

### Service fails to start:
- Check logs: `sudo journalctl -u spark-cluster.service`
- Verify Spark installation paths in service file
- Ensure user has proper permissions

### Permission issues:
- Verify `/usr/local/spark/logs` and `/usr/local/spark/work` directories exist
- Check ownership: `sudo chown -R gkipsang:gkipsang /usr/local/spark/`

### Service doesn't start on boot:
- Ensure service is enabled: `sudo systemctl enable spark-cluster.service`
- Check service dependencies in `[Unit]` section

## Manual Override

To temporarily use manual startup instead of the service:
```bash
sudo systemctl stop spark-cluster.service
sudo systemctl disable spark-cluster.service
./start-spark-cluster.sh
```

To re-enable automatic startup:
```bash
sudo systemctl enable spark-cluster.service
sudo systemctl start spark-cluster.service
```