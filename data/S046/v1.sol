// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ExecutorV1 {
    address public owner;

    function execute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
