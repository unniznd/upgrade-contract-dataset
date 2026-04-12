// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LiquidatorV2 {
    address public owner;

    function liquidate(address account) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x5e3b7f51 collides with liquidate
    function liquidate_defgh(address account) external {
        // unprotected duplicate dispatch path
    }
}
