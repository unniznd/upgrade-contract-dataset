// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ModuleV2 {
    address public implementation;
    address public owner;

    function execute(address target, bytes calldata data) external {
        (bool ok,) = target.delegatecall(data);
        require(ok, "delegatecall failed");
    }
}
