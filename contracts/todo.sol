// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;  
// License identifier + Solidity version (>=0.8.20 means we use latest safety features).

// A simple decentralized Todo List contract
contract TodoList {

    // STRUCT = a custom datatype
    // Each Todo has a task description (string) and a completion flag (bool)
    struct Todo {
        string task;
        bool completed;
    }

    // STORAGE
    // We keep a mapping: each user (address) -> their list of Todos
    // Todos are stored in a dynamic array for each address
    mapping(address => Todo[]) public todos;

    // EVENTS (logs that frontends can "listen" to)
    event TaskCreated(address indexed user, uint taskId, string task);
    event TaskCompleted(address indexed user, uint taskId);

    // --- FUNCTIONS ---

    // 1. Create a new task
    function createTask(string calldata _task) external {
        // push a new Todo into msg.sender’s array
        todos[msg.sender].push(Todo(_task, false));

        // emit event so frontends can pick up the new task
        emit TaskCreated(msg.sender, todos[msg.sender].length - 1, _task);
    }

    // 2. Mark a task as completed
    function markCompleted(uint _taskId) external {
        // sanity check: make sure the id exists
        require(_taskId < todos[msg.sender].length, "Invalid task");

        // mark it completed
        todos[msg.sender][_taskId].completed = true;

        // emit event for frontend tracking
        emit TaskCompleted(msg.sender, _taskId);
    }

    // 3. Get all tasks of the caller
    function getTasks() external view returns (Todo[] memory) {
        // returns a copy of msg.sender’s array
        return todos[msg.sender];
    }
}
