---
title: kafka
---

# Kafka

https://github.com/obsidiandynamics/kafdrop 6.2k
https://github.com/redpanda-data/console 4.4k
https://github.com/tchiotludo/akhq 3.9k
https://github.com/kafbat/kafka-ui 2.9k
https://github.com/provectus/kafka-ui 12.3k abandoned

Kafka: distributed system consisting of servers, clients; communicating over TCP.

Servers:

- Some form the storage layer, called `brokers`
- Other run `Kafka Connect` to continuously import and export data as event streams.

Clients: read, write, process streams of events.

Event:

- Is a record or message
- Has `key`, `value`, `timestamp`, `metadata` (optional)
- Organized & storaged in **topics**.
- with the same key are written to the same partition.

Producers: publish (write) events to Kafka.

Consumers: subscribe to (read & process) events.

Topics are partitioned: spread over a number of "buckets" located on different `brokers`.

## Installation

```yaml
services:
  kafka:
    image: apache/kafka
    ports:
      - '9092:9092'
    environment:
      KAFKA_NODE_ID: 1
      KAFKA_LISTENER_SECURITY_PROTOCOL_MAP: 'CONTROLLER:PLAINTEXT,PLAINTEXT:PLAINTEXT,PLAINTEXT_HOST:PLAINTEXT'
      KAFKA_ADVERTISED_LISTENERS: 'PLAINTEXT_HOST://localhost:9092,PLAINTEXT://kafka:19092'
      KAFKA_PROCESS_ROLES: 'broker,controller'
      KAFKA_CONTROLLER_QUORUM_VOTERS: '1@kafka:29093'
      KAFKA_LISTENERS: 'CONTROLLER://:29093,PLAINTEXT_HOST://:9092,PLAINTEXT://:19092'
      KAFKA_INTER_BROKER_LISTENER_NAME: 'PLAINTEXT'
      KAFKA_CONTROLLER_LISTENER_NAMES: 'CONTROLLER'
      KAFKA_OFFSETS_TOPIC_REPLICATION_FACTOR: 1
      KAFKA_GROUP_INITIAL_REBALANCE_DELAY_MS: 0
      KAFKA_TRANSACTION_STATE_LOG_MIN_ISR: 1
      KAFKA_TRANSACTION_STATE_LOG_REPLICATION_FACTOR: 1
```
