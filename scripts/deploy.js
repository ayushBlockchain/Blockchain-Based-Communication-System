const hre = require("hardhat");

async function main() {
  // Get the contract factory
  const Chat = await hre.ethers.getContractFactory("Chat");

  // Deploy the contract
  const chat = await Chat.deploy();

  // Wait for deployment to finish
  await chat.deployed();

  console.log("✅ Chat contract deployed to:", chat.address);
}

// Run the script
main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
