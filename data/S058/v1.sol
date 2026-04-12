// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BatcherV1 {
    address public owner;

    function batchTransfer(address[] calldata tos, uint256[] calldata amounts) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
