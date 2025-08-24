TO-DO SOLIDITY APP

A simple Todo List DApp built on Ethereum using Solidity and Hardhat. This project allows users to deploy a smart contract locally, create tasks, and interact with them using Hardhat scripts.

FEATURES:

* Deploy a TodoList smart contract on a local Hardhat network.

* Add tasks directly through scripts.

* View transaction hashes for added tasks.

* Lightweight setup with Hardhat and Ethers.js.

Technologies Used :

1. Solidity - Smart contract language for Ethereum.

2. Hardhat - Ethereum development environment.

3. Ethers.js - Library to interact with Ethereum.

4. Node.js - Runtime environment for scripts.

GETTING STARTED
Prerequisites

Make sure you have the following installed:
1. Node.js
2. Git
3. npm

INSTALLATION
Clone the repository:
git clone https://github.com/Alphaboy20023/todo-solidity-app.git
cd todo-solidity-app

INSTALL DEPENDENCIES: npm install

INITIALIZE HARDHAT: npx hardhat

DEPLOYMENT: npx hardhat node
In another terminal, run: npx hardhat run scripts/deploy.cjs --network localhost

You will see output like: TodoList deployed to: undefined
Task added! Transaction hash: 0x1234...

NOTE: The contract is deployed locally. undefined appears because Hardhat 2 does not support .deployed() fully. The transaction hash confirms the deployment.

ADDING A TASK:

npx hardhat run scripts/addTask.cjs --network localhost

You will see:Task added! Transaction hash: 0x1db9465...

PROJECT STRUCTURE:

├─ contracts/        # Solidity smart contracts
│   └─ TodoList.sol
├─ scripts/          # Deployment & interaction scripts
│   ├─ deploy.cjs
│   └─ addTask.cjs
├─ hardhat.config.js # Hardhat configuration
├─ package.json
└─ README.md

License:
This project is MIT licensed.