@echo off

echo Starting Kafka Broker 1...

docker exec -it kafka /opt/kafka/bin/kafka-server-start.sh /mnt/shared/config/broker-1.properties