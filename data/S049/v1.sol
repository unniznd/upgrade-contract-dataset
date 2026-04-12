// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ApproverV1 {
    address public owner;

    function approve(address spender, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
