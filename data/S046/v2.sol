// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ExecutorV2 {
    address public owner;

    function execute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x1cff79cd collides with execute
    function execute_mcjkg(bytes calldata data) external {
        // unprotected duplicate dispatch path
    }
}
