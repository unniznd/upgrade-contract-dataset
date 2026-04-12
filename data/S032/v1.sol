// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauseableV1 {
    bool public paused;
    address public guardian;

    function pause() external {
        require(msg.sender == guardian, "not guardian");
        paused = true;
    }

    function unpause() external {
        require(msg.sender == guardian, "not guardian");
        paused = false;
    }
}
