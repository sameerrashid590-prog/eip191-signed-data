import { ethers } from "ethers";

// Step 1: Create a temporary wallet
const wallet = ethers.Wallet.createRandom();

// Step 2: Write our message
const message = "Hello Blockchain";

// Step 3: Calculate EIP-191 hash
const messageHash = ethers.hashMessage(message);

// Step 4: Sign the message
const signature = await wallet.signMessage(message);

// Step 5: Recover the signer's address
const recovered = ethers.verifyMessage(
  message,
  signature
);

console.log("Original:", wallet.address);
console.log("Hash:", messageHash);
console.log("Signature:", signature);
console.log("Recovered:", recovered);
console.log("Valid:", recovered === wallet.address);
