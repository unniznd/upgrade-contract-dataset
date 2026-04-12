// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauseableV2 {
    address public guardian;
    bool public paused;

    function pause() external {
        require(msg.sender == guardian, "not guardian");
        paused = true;
    }

    function unpause() external {
        require(msg.sender == guardian, "not guardian");
        paused = false;
    }
}
