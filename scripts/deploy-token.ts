import { network } from "hardhat";

const { viem, networkName } = await network.create();
const [walletClient] = await viem.getWalletClients();
const publicClient = await viem.getPublicClient();

const deployer = walletClient.account.address;
console.log(`Deploying MyToken to ${networkName}...`);
console.log(`Deployer: ${deployer}`);

const balance = await publicClient.getBalance({ address: deployer });
console.log(`Balance: ${balance} wei`);

const token = await viem.deployContract("MyToken", [
  deployer,
  1_000_000n,
]);

console.log("MyToken address:", token.address);
console.log("Deployment successful.");
