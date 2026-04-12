// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BalanceV1 {
    uint256 public balance;
    address public owner;

    function deposit(uint256 amt) external {
        balance += amt;
    }
}
