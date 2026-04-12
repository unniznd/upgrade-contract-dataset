// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LiquidatorV1 {
    address public owner;

    function liquidate(address account) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
