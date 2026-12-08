const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying DEXSwap...");

  const Factory = await ethers.getContractFactory("DEXSwap");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("DEXSwap deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
