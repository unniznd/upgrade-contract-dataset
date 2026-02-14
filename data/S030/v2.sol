// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauserV2 {
    address public owner;
    bool public paused;
    uint256 public pauseCount;

    function pause() external {
        require(msg.sender == owner, "not owner");
        paused = true;
        pauseCount++;
    }

    function unpause() external {
        require(msg.sender == owner, "not owner");
        paused = false;
    }

    function isPaused() external view returns (bool) {
        return paused;
    }
}
