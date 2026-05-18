import { network } from "hardhat";

const { viem, networkName } = await network.create();

console.log(`Deploying MyContact to ${networkName}...`);

const contact = await viem.deployContract("MyContact", ["Hello, World!"]);

console.log("MyContact address:", contact.address);

console.log("Deployment successful.");
