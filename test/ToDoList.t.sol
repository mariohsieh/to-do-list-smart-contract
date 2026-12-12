// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.9.0;

import { Test, stdError } from "forge-std/Test.sol";
import { Task, ToDoList } from "../src/ToDoList.sol";

contract ToDoListTest is Test {
  ToDoList public toDoList;
  address public alice = makeAddr("alice");
  address public bob = makeAddr("bob");

  function setUp() public {
    toDoList = new ToDoList();
  }

  function test_GetTasks_InitiallyEmpty() public view {
    Task[] memory tasks = toDoList.getTasks();
    assertEq(tasks.length, 0);
  }

  function test_GetTask_RevertsWhenOutOfBounds() public {
    vm.expectRevert(stdError.indexOOBError);
    toDoList.getTask(0);
  }

  function test_CreateTask() public {
    vm.warp(1000);
    toDoList.createTask("Buy milk");

    Task[] memory tasks = toDoList.getTasks();
    assertEq(tasks.length, 1);

    Task memory task = toDoList.getTask(0);
    assertEq(task.content, "Buy milk");
    assertFalse(task.isComplete);
    assertEq(task.createdAt, 1000);
    assertEq(task.updatedAt, 1000);
  }

  function test_CreateMultipleTasks() public {
    vm.warp(100);
    toDoList.createTask("Task 1");
    vm.warp(200);
    toDoList.createTask("Task 2");

    Task[] memory tasks = toDoList.getTasks();
    assertEq(tasks.length, 2);
    assertEq(tasks[0].content, "Task 1");
    assertEq(tasks[0].createdAt, 100);
    assertEq(tasks[1].content, "Task 2");
    assertEq(tasks[1].createdAt, 200);
  }

  function testFuzz_CreateTask(string calldata content) public {
    toDoList.createTask(content);
    Task memory task = toDoList.getTask(0);
    assertEq(task.content, content);
    assertFalse(task.isComplete);
    assertEq(task.createdAt, block.timestamp);
    assertEq(task.updatedAt, block.timestamp);
  }

  function test_ToggleStatus() public {
    vm.warp(1000);
    toDoList.createTask("Write tests");

    vm.warp(1500);
    toDoList.toggleStatus(0);

    Task memory task = toDoList.getTask(0);
    assertTrue(task.isComplete);
    assertEq(task.content, "Write tests");
    assertEq(task.createdAt, 1000);
    assertEq(task.updatedAt, 1500);

    vm.warp(2000);
    toDoList.toggleStatus(0);

    task = toDoList.getTask(0);
    assertFalse(task.isComplete);
    assertEq(task.createdAt, 1000);
    assertEq(task.updatedAt, 2000);
  }

  function test_ToggleStatus_RevertsWhenOutOfBounds() public {
    vm.expectRevert(stdError.indexOOBError);
    toDoList.toggleStatus(0);
  }

  function test_UpdateTask() public {
    vm.warp(1000);
    toDoList.createTask("Old content");
    toDoList.toggleStatus(0);

    vm.warp(2500);
    toDoList.updateTask(0, "New content");

    Task memory task = toDoList.getTask(0);
    assertEq(task.content, "New content");
    assertTrue(task.isComplete);
    assertEq(task.createdAt, 1000);
    assertEq(task.updatedAt, 2500);
  }

  function test_UpdateTask_RevertsWhenOutOfBounds() public {
    vm.expectRevert(stdError.indexOOBError);
    toDoList.updateTask(0, "Updated");
  }

  function testFuzz_UpdateTask(string calldata newContent) public {
    toDoList.createTask("Initial");
    vm.warp(block.timestamp + 60);
    toDoList.updateTask(0, newContent);

    Task memory task = toDoList.getTask(0);
    assertEq(task.content, newContent);
    assertEq(task.updatedAt, block.timestamp);
  }

  function test_DeleteTask() public {
    vm.warp(1000);
    toDoList.createTask("First");
    toDoList.createTask("Second");
    toDoList.toggleStatus(0);

    toDoList.deleteTask(0);

    Task[] memory tasks = toDoList.getTasks();
    assertEq(tasks.length, 2);
    assertEq(tasks[0].content, "");
    assertFalse(tasks[0].isComplete);
    assertEq(tasks[0].createdAt, 0);
    assertEq(tasks[0].updatedAt, 0);

    assertEq(tasks[1].content, "Second");
    assertEq(tasks[1].createdAt, 1000);
  }

  function test_DeleteTask_RevertsWhenOutOfBounds() public {
    vm.expectRevert(stdError.indexOOBError);
    toDoList.deleteTask(0);
  }

  function test_UserIsolation() public {
    vm.prank(alice);
    toDoList.createTask("Alice task");

    vm.prank(bob);
    toDoList.createTask("Bob task");

    vm.prank(alice);
    toDoList.toggleStatus(0);

    vm.prank(alice);
    Task[] memory aliceTasks = toDoList.getTasks();
    assertEq(aliceTasks.length, 1);
    assertEq(aliceTasks[0].content, "Alice task");
    assertTrue(aliceTasks[0].isComplete);

    vm.prank(bob);
    Task[] memory bobTasks = toDoList.getTasks();
    assertEq(bobTasks.length, 1);
    assertEq(bobTasks[0].content, "Bob task");
    assertFalse(bobTasks[0].isComplete);

    vm.prank(bob);
    vm.expectRevert(stdError.indexOOBError);
    toDoList.getTask(1);
  }
}
