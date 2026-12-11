// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.9.0;

import { Script } from "forge-std/Script.sol";
import { ToDoList } from "../src/ToDoList.sol";

contract DeployToDoList is Script {
  function setUp() public {}

  function run() public returns(ToDoList) {
    vm.startBroadcast();
    ToDoList toDoList = new ToDoList();
    vm.stopBroadcast();
    return toDoList;
  }
}
