const hre = require("hardhat");

// Replace this with your deployed contract address
const TODO_LIST_ADDRESS = "0x8626f6940E2eb28930eFb4CeF49B2d1F2C9C1199";

async function main() {
  // Get the contract ABI + connect to the deployed address
  const TodoList = await hre.ethers.getContractFactory("TodoList");
  const todoList = await TodoList.attach(TODO_LIST_ADDRESS);

  // Create a new task
  const tx = await todoList.createTask("Finish Hardhat tutorial");
  await tx.wait(); // Wait for the transaction to be mined

  console.log("Task added!", TODO_LIST_ADDRESS);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
