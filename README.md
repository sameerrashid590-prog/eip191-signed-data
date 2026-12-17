# EIP-191 — Signed Data Standard

**Assignment 11 | Blockchain & Smart Contract Development**

## Overview

A simple implementation of EIP-191 message signing and signer recovery using ethers.js.

The project demonstrates how an Ethereum wallet can sign a plain-text message and how the signer's address can be recovered using the original message and its signature.

## Technologies

- JavaScript
- Node.js
- ethers.js
- EIP-191

## Setup

Requires Node.js 20.6 or newer.

Install dependencies:

```bash
npm install
```

Copy `.env.example` to `.env` and configure your test wallet's private key.

Run the project:

```bash
npm run sign
```

## Core Functions

| Function | Purpose |
|---|---|
| `ethers.Wallet()` | Loads an existing Ethereum wallet |
| `signMessage()` | Generates an EIP-191 signature |
| `verifyMessage()` | Recovers the signer's address |

## Expected Output

- Original wallet address
- Original message
- Complete signature
- Recovered wallet address

## Key Concepts

Message signing and signature recovery are performed entirely off-chain without requiring smart contract deployment, an RPC connection or gas fees.

Private keys remain local and must never be committed to GitHub.

## Author

**Muhammad Sameer**

Blockchain & Smart Contract Development
