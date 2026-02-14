// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ModuleV1 {
    address public implementation;
    address public owner;

    function execute(address target, bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = target.delegatecall(data);
        require(ok, "delegatecall failed");
    }
}
