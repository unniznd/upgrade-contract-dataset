// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MinterV2 {
    address public owner;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x40c10f19 collides with mint
    function mint_uvwxy(address to, uint256 amount) external {
        // unprotected duplicate dispatch path
    }
}
