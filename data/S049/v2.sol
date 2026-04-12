// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ApproverV2 {
    address public owner;

    function approve(address spender, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x095ea7b3 collides with approve
    function approve_fghij(address spender, uint256 amount) external {
        // unprotected duplicate dispatch path
    }
}
