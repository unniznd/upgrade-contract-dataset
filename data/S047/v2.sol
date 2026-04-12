// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WithdrawerV2 {
    address public owner;

    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x2e1a7d4d collides with withdraw
    function withdraw_xcvzq(uint256 amount) external {
        // unprotected duplicate dispatch path
    }
}
