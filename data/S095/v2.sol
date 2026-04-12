// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ParamTimelockV2 {
    address public governance;
    uint256 public interestRate;
    uint256 public pendingRate;
    uint256 public rateChangeTime;
    uint256 public constant DELAY = 1 days;

    function proposeRate(uint256 _rate) external {
        require(msg.sender == governance, "not governance");
        pendingRate = _rate;
        rateChangeTime = block.timestamp + DELAY;
    }

    function applyRate() external {
        require(block.timestamp >= rateChangeTime, "too early");
        interestRate = pendingRate;
    }

    function emergencySetRate(uint256 _rate) external {
        require(msg.sender == governance, "not governance");
        interestRate = _rate;
    }
}
