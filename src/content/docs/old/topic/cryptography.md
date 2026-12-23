---
title: cryptography
---

# cryptography

Keywords: cryptography, public key, hash function

## public key

Public key cryptography is based on pairs of keys:

- a public key: publicly available
- a private key: must be kept secret

For a key pair:

- Any can use public key to encrypt, only one with private key can decrypt.
- One can use private key to sign, anyone with public key can verify.

Usage:

- Sender use it's private key to sign, then use receiver's public key to encrypt.
- Receiver use it's private key to decrypt, then use sender's public key to verify.
