// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TreasuryACv2 {
    address public owner;
    uint256 public balance;

    function deposit() external payable {
        balance += msg.value;
    }

    function withdraw(uint256 amount) external {
        balance -= amount;
        payable(msg.sender).transfer(amount);
    }
}
