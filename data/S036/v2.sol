// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BalanceV2 {
    int256 public balance;
    address public owner;

    function deposit(uint256 amt) external {
        balance += int256(amt);
    }

    function withdraw(uint256 amt) external {
        require(msg.sender == owner, "not owner");
        balance -= int256(amt);
    }
}
