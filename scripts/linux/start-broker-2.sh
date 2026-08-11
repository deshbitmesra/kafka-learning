#!/bin/sh

CONFIG="/mnt/shared/config/broker-2.properties"
DATA_DIR="/var/lib/kafka/data"
CLUSTER_ID=$(tr -d '\r\n' < /mnt/shared/config/cluster.id)

echo "======================================"
echo " Kafka Broker 2 Startup"
echo "======================================"

if [ ! -f "$DATA_DIR/meta.properties" ]; then

    echo "Formatting Broker 2 storage..."

    /opt/kafka/bin/kafka-storage.sh format \
        --cluster-id "$CLUSTER_ID" \
        --config "$CONFIG"

    if [ $? -ne 0 ]; then
        echo "ERROR: Formatting failed."
        exit 1
    fi

else

    echo "Broker 2 storage already formatted."

fi

echo "Starting Kafka Broker 2..."

exec /opt/kafka/bin/kafka-server-start.sh "$CONFIG"