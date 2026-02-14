// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauserV1 {
    address public owner;
    bool public paused;

    function pause() external {
        require(msg.sender == owner, "not owner");
        paused = true;
    }

    function unpause() external {
        require(msg.sender == owner, "not owner");
        paused = false;
    }
}
