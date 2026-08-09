#!/bin/bash

docker run --rm apache/kafka:4.1.0 \
    /opt/kafka/bin/kafka-storage.sh random-uuid