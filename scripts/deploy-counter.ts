import { network } from "hardhat";

const { viem, networkName } = await network.create();
const publicClient = await viem.getPublicClient();

console.log(`Deploying Counter to ${networkName}...`);

const counter = await viem.deployContract("Counter");

console.log("Counter address:", counter.address);
// console.log("Calling counter.incBy(5)...");

// const tx = await counter.write.incBy([5n]);

// console.log("Waiting for the counter.incBy(5) transaction to confirm...");

// await publicClient.waitForTransactionReceipt({ hash: tx, confirmations: 1 });

console.log("Deployment successful.");
