// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MigratorV1 {
    address public implementation;
    address public owner;

    function migrate(address newImpl, bytes calldata initData) external {
        require(msg.sender == owner, "not owner");
        implementation = newImpl;
        (bool ok,) = newImpl.delegatecall(initData);
        require(ok, "migration failed");
    }
}
