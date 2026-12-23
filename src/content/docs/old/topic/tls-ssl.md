---
title: tls-ssl
---

### Step-by-Step Process of Generating SSL Certificates

Generating SSL certificates involves creating a private key, a certificate signing request (CSR), and a certificate

#### 1. Generate a Private Key (key.pem)

The private key is a secret key used to encrypt data sent between the server and clients.
This key must be kept secure and not shared with anyone.

```sh
openssl genrsa -out key.pem 2048
```

#### 2. Create a Certificate Signing Request (CSR) (csr.pem)

The CSR is a request for a digital certificate. It contains the public key (derived from the private key) and information about the entity requesting the certificate.
This request is typically sent to a Certificate Authority (CA) to issue a certificate.

```sh
openssl req -new -key key.pem -out csr.pem
```

3. Generate a Self-Signed Certificate (cert.pem)
   A self-signed certificate is signed with your own private key, rather than a CA.
   This is useful for testing and development but not recommended for production environments.

```sh
openssl x509 -req [-days 365] -in csr.pem -signkey key.pem -out cert.pem
```

### How It Works in HTTPS

#### 1. SSL/TLS Handshake:

- The client requests a secure connection to the server.
- The server responds by sending its certificate (cert.pem) to the client.
- The client verifies the certificate against its list of trusted CAs (or directly trusts the certificate if it's self-signed for testing purposes).
- The client generates a session key, encrypts it with the server's public key (extracted from the certificate), and sends it to the server.

#### 2. Data Encryption:

- The server uses its private key (key.pem) to decrypt the session key sent by the client.
- Both the server and client now share the session key, which is used for encrypting and decrypting the data exchanged during the session.

### How the Session Key Works

#### 1. Asymmetric Encryption for Key Exchange:

- During the SSL/TLS handshake, the server sends its public key (part of the certificate) to the client.
- The client generates a random session key and encrypts it with the server's public key, then sends it to the server.
- The server decrypts the session key using its private key.

#### 2. Symmetric Encryption for Data Transfer:

- Both the client and server now have the session key.
- They use this session key for encrypting and decrypting the data exchanged during the session.

### SSL/TLS Handshake Example

1. Client Hello: The client requests a secure connection.
2. Server Hello: The server responds with its public key (certificate).
3. Key Exchange: The client generates a session key, encrypts it with the server’s public key, and sends it to the server.
4. Session Key Established: The server decrypts the session key with its private key.
5. Secure Communication: Both the client and server use the session key for symmetric encryption of the data exchanged during the session.

### More

```sh
# extracting Your Public Key
openssl rsa -in client-key.pem -pubout -out client-public.pem
# allow invalid certificates for resources loaded from localhost
chrome://flags/#allow-insecure-localhost
```

### References

https://www.digicert.com/kb/ssl-support/openssl-quick-reference-guide.htm
