// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DepositorV2 {
    address public owner;

    function deposit() external payable {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0xd0e30db0 collides with deposit
    function deposit_zabcd() external payable {
        // unprotected duplicate dispatch path
    }
}
