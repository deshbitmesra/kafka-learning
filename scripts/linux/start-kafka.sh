#!/bin/sh

CONFIG="/mnt/shared/config/broker-1.properties"
DATA_DIR="/var/lib/kafka/data"
CLUSTER_ID=$(tr -d '\r\n' < /mnt/shared/config/cluster.id)

echo "======================================"
echo " Kafka Broker 1 Startup"
echo "======================================"
echo "Cluster ID: $CLUSTER_ID"
echo "Config:     $CONFIG"
echo "Data:       $DATA_DIR"
echo "======================================"

if [ ! -f "$DATA_DIR/meta.properties" ]; then
    echo "Kafka storage is not formatted."
    echo "Formatting storage..."

    /opt/kafka/bin/kafka-storage.sh format \
        --cluster-id "$CLUSTER_ID" \
        --config "$CONFIG"

    if [ $? -ne 0 ]; then
        echo "ERROR: Kafka storage formatting failed."
        exit 1
    fi

    echo "Storage formatting completed."
else
    echo "Kafka storage is already formatted."

    if ! grep -q "cluster.id=$CLUSTER_ID" "$DATA_DIR/meta.properties"; then
        echo "ERROR: Cluster ID does not match existing storage."
        echo "Expected: $CLUSTER_ID"
        echo "Found:"
        grep "cluster.id=" "$DATA_DIR/meta.properties"
        exit 1
    fi

    echo "Cluster ID verified."
fi

echo "Starting Kafka Broker 1..."

exec /opt/kafka/bin/kafka-server-start.sh "$CONFIG"