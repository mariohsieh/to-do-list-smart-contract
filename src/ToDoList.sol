// SPDX-License-Identifier: MIT
pragma solidity ^0.9.0;

// define task structure
struct Task {
  uint256 id;
  string content;
  bool isComplete;
  uint256 createdAt;
  uint256 updatedAt;
}

contract ToDoList {
  // keep track of total tasks created
  uint256 private counter;

  // define an address => array of tasks mapping
  mapping(address => Task[]) private Tasks;

  constructor() {
    // initialize task counter
    counter = 0;
  }

  function createTask(string calldata _content) external {
    // two different ways to set structs
    // Task memory newTask = Task(counter++, _content, false, block.timestamp);
    uint256 timestamp = block.timestamp;
    Task memory newTask = Task({
      id: ++counter,
      content: _content,
      isComplete: false,
      createdAt: timestamp,
      updatedAt: timestamp
    });

    Tasks[msg.sender].push(newTask);
  }

  // get all tasks
  function getTasks() external view returns(Task[] memory) {
    // use msg.sender address to find array of tasks
    Task[] memory tasks = Tasks[msg.sender];
    return tasks;
  }

  // get single task
  function getTask(uint256 _taskIndex) external view returns(Task memory) {
    // use msg.sender addres to find array of tasks
    // then use taskIndex from function argument to locate task
    Task memory task = Tasks[msg.sender][_taskIndex];
    return task;
  }

  // toggle task status
  function toggleStatus(uint256 _taskIndex) external {
    // flip isComplete status
    Tasks[msg.sender][_taskIndex].isComplete = !Tasks[msg.sender][_taskIndex].isComplete;
    // set new updatedAt timestamp
    Tasks[msg.sender][_taskIndex].updatedAt = block.timestamp;
  }

  // update task
  function updateTask(uint256 _taskId, string calldata _content) external {
    if (_taskId == 0) {
      return;
    }

    Task[] memory tasks = Tasks[msg.sender];
    uint256 tasksLength = tasks.length;
    for (uint256 i = 0; i < tasksLength; i++) {
      if (tasks[i].id == _taskId) {
        tasks[i].content = _content;
        tasks[i].updatedAt = block.timestamp;
        Tasks[msg.sender][i] = tasks[i];
        break;
      }
    }
  }

  // delete task using task index
  function deleteTask(uint256 _taskIndex) external {
    delete Tasks[msg.sender][_taskIndex];
  }
}
