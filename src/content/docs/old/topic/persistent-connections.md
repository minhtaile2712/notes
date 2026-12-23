---
title: persistent-connections
---

Great follow-up question! When I mentioned "persistent connections" in the context of Cloudflare Tunnel, I was referring to technologies and protocols that maintain long-lived, open connections between two endpoints, enabling bidirectional communication. While Cloudflare Tunnel may use **WebSockets** or similar technologies (such as HTTP/2 or QUIC), the general concept of persistent connections is applicable across several different use cases.

Here are some common **persistent connection** technologies used in networking and web applications:

## 1. **WebSockets**

- **Description**: WebSockets provide full-duplex, bidirectional communication over a single, long-lived TCP connection. Once the connection is established, data can flow in both directions at any time, which is ideal for real-time web applications (e.g., chat apps, live notifications, multiplayer games).
- **Use Cases**: Real-time communication, live updates, notifications, collaborative applications.
- **Example**: Cloudflare Tunnel could use WebSockets to maintain a persistent connection between your server and Cloudflare's network.

## 2. **HTTP/2 (and HTTP/3)**

- **Description**: HTTP/2 and HTTP/3 are versions of the HTTP protocol that improve performance by allowing multiple streams of data (requests and responses) to be multiplexed over a single connection. These protocols reduce overhead by reducing latency and improving throughput.
- **Use Cases**: Websites, web APIs, streaming services.
- **Example**: Cloudflare Tunnel could leverage HTTP/2 or HTTP/3 to maintain multiple simultaneous requests over a single, long-lived connection between Cloudflare and your backend server.

## 3. **QUIC (Quick UDP Internet Connections)**

- **Description**: QUIC is a transport layer protocol developed by Google (now being standardized by IETF) that builds on UDP. It supports multiplexing, low latency, and encryption (TLS by default) similar to HTTP/2 but with faster connection establishment times, making it a good option for modern web apps.
- **Use Cases**: Fast, secure communication for web applications, real-time data transmission, video streaming.
- **Example**: Cloudflare Tunnel could use QUIC for very low-latency, secure communication between your server and Cloudflare's edge nodes.

## 4. **TLS Persistent Connections**

- **Description**: Traditional TLS connections are often short-lived, but in some cases (like with HTTP/2 or QUIC), you can maintain a persistent TLS connection that remains open over time. This avoids the overhead of frequently establishing new connections, which is common in protocols like HTTP/1.1.
- **Use Cases**: Secure communication channels for HTTPS websites and APIs that require low latency and high throughput.
- **Example**: A TLS-based persistent connection might be used by Cloudflare Tunnel to secure the communication between your infrastructure and Cloudflare’s network.

## 5. **TCP Long-Lived Connections**

- **Description**: Many network applications use plain TCP connections that are kept open for long periods. These connections don't need to establish new connections for every request, reducing the latency of subsequent data transfers.
- **Use Cases**: Messaging services (e.g., MQTT for IoT), real-time data streaming (e.g., financial market data), and database connections.
- **Example**: A Cloudflare Tunnel may use a long-lived, encrypted TCP connection to handle a steady stream of HTTP requests from Cloudflare.

## 6. **SSH (Secure Shell) Persistent Connections**

- **Description**: SSH connections can remain open for extended periods, allowing secure, encrypted access to remote servers or even port-forwarding through the connection. SSH can maintain a session for remote management, file transfers, and tunneling.
- **Use Cases**: Remote server administration, secure file transfers, port forwarding.
- **Example**: While not directly related to Cloudflare Tunnel, SSH uses persistent connections in a similar way, allowing secure tunneling for services behind firewalls.

## 7. **BOSH (XMPP over HTTP)**

- **Description**: BOSH (Bidirectional-streams Over Synchronous HTTP) is a protocol used for maintaining persistent connections between a web server and client via HTTP. It’s often used with XMPP (Extensible Messaging and Presence Protocol) to maintain long-lived connections for real-time messaging.
- **Use Cases**: Real-time messaging, chat applications, presence detection.
- **Example**: Some cloud-based real-time chat services might use BOSH to maintain a persistent, bidirectional connection between a web client and the server.

**Summary of Technologies and Examples**:

| Technology     | Type of Connection         | Example Use Cases                        |
| -------------- | -------------------------- | ---------------------------------------- |
| WebSockets     | Full-duplex, bidirectional | Chat apps, live notifications, games     |
| HTTP/2         | Multiplexed streams        | Web apps, APIs, video streaming          |
| QUIC           | Low-latency, secure        | Real-time communication, video streaming |
| TLS Persistent | Secure, long-lived         | HTTPS, secure web applications           |
| TCP Long-Lived | Basic TCP, encrypted       | IoT, real-time financial data            |
| SSH            | Secure remote management   | Server admin, tunneling, file transfer   |
| BOSH           | Over HTTP, persistent      | Real-time chat, presence systems         |

**Conclusion**:
Cloudflare Tunnel likely uses **WebSockets**, **HTTP/2**, or even **QUIC** (depending on the configuration) to establish a persistent connection between your server and Cloudflare's edge network. These protocols help ensure that data can be transmitted back and forth in real-time, even though your server maintains only outbound connections. This makes the Cloudflare Tunnel highly secure and performant while also providing the ability to handle incoming traffic via the tunnel.
