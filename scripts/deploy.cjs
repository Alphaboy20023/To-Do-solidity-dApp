// scripts/deploy.cjs
const hre = require("hardhat");

async function main() {
  // 1️⃣ Get the contract factory
  const TodoList = await hre.ethers.getContractFactory("TodoList");

  // 2️⃣ Deploy the contract
  const todoList = await TodoList.deploy();

  // 3️⃣ Wait for the deployment transaction to be mined
  // await todoList.deployTransaction.wait();

  console.log("✅ TodoList deployed to:", todoList.address);

  // 4️⃣ Add a task
  const tx = await todoList.createTask("Finish Hardhat tutorial");
  await tx.wait(); // Wait for the task to be mined
  console.log("✅ Task added! Transaction hash:", tx.hash);
}

// Run the script and catch errors
main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
