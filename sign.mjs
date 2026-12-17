import { ethers } from "ethers";

const wallet = new ethers.Wallet(process.env.PRIVATE_KEY);

const message = "Hello Blockchain";

const signature = await wallet.signMessage(message);

const recovered = ethers.verifyMessage(message, signature);

console.log("Wallet:", wallet.address);
console.log("Message:", message);
console.log("Signature:", signature);
console.log("Recovered:", recovered);
