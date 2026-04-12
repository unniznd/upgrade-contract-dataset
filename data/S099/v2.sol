// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultOverrideV2 {
    address public owner;
    uint256 public withdrawLimit;

    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        require(amount <= withdrawLimit, "over limit");
        payable(owner).transfer(amount);
    }

    function emergencyWithdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        payable(owner).transfer(amount);
    }
}
