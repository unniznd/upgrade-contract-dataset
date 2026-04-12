// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ClaimerV2 {
    address public owner;

    function claim(address recipient) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x1e83409a collides with claim
    function claim_efghi(address recipient) external {
        // unprotected duplicate dispatch path
    }
}
