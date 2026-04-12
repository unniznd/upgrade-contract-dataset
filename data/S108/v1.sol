// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultSafeV1 {
    uint256 public totalDeposits;
    address public admin;

    function deposit() external payable {
        totalDeposits += msg.value;
    }
}
