// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmergencyStopV1 {
    address public guardian;
    bool public stopped;

    modifier onlyGuardian() {
        require(msg.sender == guardian, "not guardian");
        _;
    }

    function stop() external onlyGuardian {
        stopped = true;
    }

    function resume() external onlyGuardian {
        stopped = false;
    }
}
