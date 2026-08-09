# Kafka Learning

This repository contains my Kafka learning environment.

Goals:

- Learn Kafka fundamentals
- Learn Docker-based Kafka deployment
- Learn Producers and Consumers
- Learn Consumer Groups
- Learn Replication
- Learn Kafka Streams
- Learn Kafka Connect
- Learn Monitoring
- Learn Spring Boot integration

==============================================================
Listeners in server-1.properties:
----------------------------------------------------------------------------------------

Step 1 — Add listeners

Add this to broker-1.properties:

listeners=PLAINTEXT://:9092,CONTROLLER://:9093

So your file becomes:

process.roles=broker,controller
node.id=1
controller.quorum.voters=1@kafka:9093
listeners=PLAINTEXT://:9092,CONTROLLER://:9093
----------------------------------------------------------------------------------------
Stop there.

What does listeners mean?

Think of your house.

It has different doors.

House

 ┌─────────────┐
 │             │
 │ Front Door  │  ← Visitors
 │             │
 │ Side Door   │  ← Family
 │             │
 └─────────────┘

Kafka is the same.

It opens "doors" (network sockets) for different types of traffic.

Door 1
PLAINTEXT://:9092

Who uses this?

Producer
Consumer
Kafka CLI
Spring Boot
Kafka UI

Everything that behaves like a client.

Door 2
CONTROLLER://:9093

Who uses this?

Only controllers.

In our current setup:

Broker
      │
      ▼
Controller

they're running in the same process, but Kafka still requires a separate controller listener.

Later, in a 3-controller cluster, controller nodes will communicate over this listener.

Why the colon?
PLAINTEXT://:9092

Notice there's nothing before the colon.

That means:

"Listen on all network interfaces."

Equivalent to:

0.0.0.0:9092

So Kafka accepts connections regardless of which interface the traffic arrives on.

Why not write kafka:9092?

Excellent question.

Because listeners tells Kafka where to bind (open sockets), not how others should find it.

----------------------------------------------------------------------------------------
Binding is about:
----------------------------------------------------------------------------------------
"Open this port on this machine."

Advertising (which we'll cover next) is about:

"Tell clients how to reach me."

Those are different concepts, and mixing them up is one of the most common Kafka networking mistakes.