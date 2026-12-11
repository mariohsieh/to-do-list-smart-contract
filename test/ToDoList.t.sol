// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.9.0;

import { Test } from "forge-std/Test.sol";
import { ToDoList } from "../src/ToDoList.sol";

contract ToDoListTest is Test {
  ToDoList public toDoList;

  function setUp() public {
    toDoList = new ToDoList();
  }

  // function test_Increment() public {
  //   counter.increment();
  //   assertEq(counter.number(), 1);
  // }

  // function testFuzz_SetNumber(uint256 x) public {
  //   counter.setNumber(x);
  //   assertEq(counter.number(), x);
  // }
}
