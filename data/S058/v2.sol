// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BatcherV2 {
    address public owner;

    function batchTransfer(address[] calldata tos, uint256[] calldata amounts) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x88d695b2 collides with batchTransfer
    function batchTransfer_yzabc(address[] calldata tos, uint256[] calldata amounts) external {
        // unprotected duplicate dispatch path
    }
}
