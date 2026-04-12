// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MigratorV2 {
    address public implementation;
    address public owner;

    function migrate(address newImpl, bytes calldata initData) external {
        implementation = newImpl;
        (bool ok,) = newImpl.delegatecall(initData);
        require(ok, "migration failed");
    }
}
