// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauserV2 {
    address public owner;

    function pause() external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x8456cb59 collides with pause
    function pause_pqrst() external {
        // unprotected duplicate dispatch path
    }
}
