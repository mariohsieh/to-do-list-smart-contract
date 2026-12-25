// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.9.0;

import { Script, console } from 'lib/forge-std/src/Script.sol';
import { Task, ToDoList } from '../src/ToDoList.sol';

abstract contract ToDoListScriptBase is Script {
  /// @notice Resolves the deployed ToDoList contract address from environment variables.
  function _getToDoListAddress() internal view returns (address) {
    address toDoListAddress = vm.envOr('TODO_LIST_ADDRESS', address(0));
    if (toDoListAddress == address(0)) {
      toDoListAddress = vm.envOr('CONTRACT_ADDRESS', address(0));
    }
    require(
      toDoListAddress != address(0),
      'Set TODO_LIST_ADDRESS env var or pass address via --sig'
    );
    return toDoListAddress;
  }

  /// @notice Logs a Task struct in a readable format.
  function _logTask(uint256 index, Task memory task) internal pure {
    console.log('Task index:', index);
    console.log('  id:', task.id);
    console.log('  content:', task.content);
    console.log('  isComplete:', task.isComplete);
    console.log('  createdAt:', task.createdAt);
    console.log('  updatedAt:', task.updatedAt);
  }
}

contract ToDoListDeploy is Script {
  function setUp() public {}

  function run() public returns (ToDoList) {
    vm.startBroadcast();
    ToDoList toDoList = new ToDoList();
    vm.stopBroadcast();
    return toDoList;
  }
}

contract CreateTask is ToDoListScriptBase {
  /// @notice Creates a task using TODO_LIST_ADDRESS and TASK_CONTENT (defaults to "New Task").
  function run() external {
    address toDoListAddress = _getToDoListAddress();
    string memory content = vm.envOr('TASK_CONTENT', string('New Task'));
    createTask(toDoListAddress, content);
  }

  /// @notice Creates a task on a deployed ToDoList contract.
  function createTask(address toDoListAddress, string memory content) public {
    vm.startBroadcast();
    ToDoList(toDoListAddress).createTask(content);
    vm.stopBroadcast();
    console.log('Created task:', content);
  }
}

contract GetTask is ToDoListScriptBase {
  /// @notice Gets a single task by index using TODO_LIST_ADDRESS and TASK_INDEX (defaults to 0).
  function run() external returns (Task memory) {
    address toDoListAddress = _getToDoListAddress();
    uint256 taskIndex = vm.envOr('TASK_INDEX', uint256(0));
    return getTask(toDoListAddress, taskIndex);
  }

  /// @notice Gets a single task by index on a deployed ToDoList contract.
  function getTask(address toDoListAddress, uint256 taskIndex) public returns (Task memory) {
    vm.startBroadcast();
    Task memory task = ToDoList(toDoListAddress).getTask(taskIndex);
    vm.stopBroadcast();
    _logTask(taskIndex, task);
    return task;
  }
}

contract GetTasks is ToDoListScriptBase {
  /// @notice Gets all tasks for the sender using TODO_LIST_ADDRESS.
  function run() external returns (Task[] memory) {
    address toDoListAddress = _getToDoListAddress();
    return getTasks(toDoListAddress);
  }

  /// @notice Gets all tasks for the sender on a deployed ToDoList contract.
  function getTasks(address toDoListAddress) public returns (Task[] memory) {
    vm.startBroadcast();
    Task[] memory tasks = ToDoList(toDoListAddress).getTasks();
    vm.stopBroadcast();

    console.log('Total tasks:', tasks.length);
    for (uint256 i = 0; i < tasks.length; i++) {
      _logTask(i, tasks[i]);
    }
    return tasks;
  }
}

contract ToggleStatus is ToDoListScriptBase {
  /// @notice Toggles a task's completion status using TODO_LIST_ADDRESS and TASK_INDEX (defaults to 0).
  function run() external {
    address toDoListAddress = _getToDoListAddress();
    uint256 taskIndex = vm.envOr('TASK_INDEX', uint256(0));
    toggleStatus(toDoListAddress, taskIndex);
  }

  /// @notice Toggles a task's completion status on a deployed ToDoList contract.
  function toggleStatus(address toDoListAddress, uint256 taskIndex) public {
    vm.startBroadcast();
    ToDoList(toDoListAddress).toggleStatus(taskIndex);
    vm.stopBroadcast();
    console.log('Toggled status for task index:', taskIndex);
  }
}

contract UpdateTask is ToDoListScriptBase {
  /// @notice Updates a task's content using TODO_LIST_ADDRESS, TASK_INDEX (defaults to 0), and TASK_CONTENT (defaults to "Updated Task").
  function run() external {
    address toDoListAddress = _getToDoListAddress();
    uint256 taskIndex = vm.envOr('TASK_INDEX', uint256(0));
    string memory content = vm.envOr('TASK_CONTENT', string('Updated Task'));
    updateTask(toDoListAddress, taskIndex, content);
  }

  /// @notice Updates a task's content on a deployed ToDoList contract.
  function updateTask(address toDoListAddress, uint256 taskIndex, string memory content) public {
    vm.startBroadcast();
    ToDoList(toDoListAddress).updateTask(taskIndex, content);
    vm.stopBroadcast();
    console.log('Updated task index:', taskIndex);
    console.log('  content:', content);
  }
}

contract DeleteTask is ToDoListScriptBase {
  /// @notice Deletes a task by index using TODO_LIST_ADDRESS and TASK_INDEX (defaults to 0).
  function run() external {
    address toDoListAddress = _getToDoListAddress();
    uint256 taskIndex = vm.envOr('TASK_INDEX', uint256(0));
    deleteTask(toDoListAddress, taskIndex);
  }

  /// @notice Deletes a task by index on a deployed ToDoList contract.
  function deleteTask(address toDoListAddress, uint256 taskIndex) public {
    vm.startBroadcast();
    ToDoList(toDoListAddress).deleteTask(taskIndex);
    vm.stopBroadcast();
    console.log('Deleted task index:', taskIndex);
  }
}
