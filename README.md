# EIP-191 signed data

## Recovered assignment

The original lesson signed “Hello Blockchain” with a temporary ethers wallet and recovered the signer. The Solidity verifier is included alongside the script.

[Open the recovered files](./original/)

## Earlier upload and practice files

The notes below accompanied the earlier upload. Files elsewhere in this repository include reconstructed practice examples.

An Ethereum personal signature covers a prefixed message. Here the signed message is a 32-byte hash. In ethers use signer.signMessage(getBytes(hash)). Run `forge test` for a local sign-and-recover example.

## Origin

Reconstructed practice assignment prepared from the bootcamp topic list. This version has no recorded testnet deployment.

## Build

From this folder run `npm install` and `forge build` with Node.js and Foundry installed. Use a local chain for practice.
