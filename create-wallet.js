// npm install ethers
const { ethers } = require("ethers");

function createWallet() {
  const wallet = ethers.Wallet.createRandom();

  console.log("Address:", wallet.address);
  console.log("Private Key:", wallet.privateKey);
  console.log("Mnemonic:", wallet.mnemonic.phrase);

  return {
    address: wallet.address,
    privateKey: wallet.privateKey,
    mnemonic: wallet.mnemonic.phrase,
  };
}

createWallet();