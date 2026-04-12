// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmergencyStopV2 {
    address public guardian;
    bool public stopped;

    function stop() external {
        stopped = true;
    }

    function resume() external {
        require(msg.sender == guardian, "not guardian");
        stopped = false;
    }
}
