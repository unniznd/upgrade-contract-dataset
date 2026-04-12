// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockProxyV1 {
    address public implementation;
    address public owner;
    address public pendingImpl;
    uint256 public upgradeTime;
    uint256 public constant DELAY = 2 days;

    function proposeUpgrade(address newImpl) external {
        require(msg.sender == owner, "not owner");
        pendingImpl = newImpl;
        upgradeTime = block.timestamp + DELAY;
    }

    function executeUpgrade() external {
        require(msg.sender == owner, "not owner");
        require(block.timestamp >= upgradeTime, "too early");
        implementation = pendingImpl;
    }
}
