// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

contract ToDoList {
  // keep track of total tasks created
  uint256 private counter;

  // define task structure
  struct Task {
    uint256 id;
    string content;
    bool isComplete;
    uint256 timestamp;
  }

  // define an address => array of tasks mapping
  mapping(address => Task[]) private Users;

  constructor() {
    // initialize task counter
    counter = 1;
  }

  function createTask(string calldata _content) external {
    // two different ways to set structs
    // Task memory newTask = Task(counter++, _content, false, block.timestamp);
    Task memory newTask = Task({
      id: counter++,
      content: _content,
      isComplete: false,
      timestamp: block.timestamp
    });

    Users[msg.sender].push(newTask);
  }

  // get all tasks
  function getTasks() external view returns(Task[] memory) {
    // use msg.sender addres to find array of tasks
    Task[] memory tasks = Users[msg.sender];
    return tasks;
  }

  // get single task
  function getTask(uint256 _taskIndex) external view returns(Task memory) {
    // use msg.sender addres to find array of tasks
    // then use taskIndex from function argument to locate task
    Task memory task = Users[msg.sender][_taskIndex];
    return task;
  }
}
