// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultSafeV2 {
    uint256 public totalDeposits;
    address public admin;

    function deposit() external payable {
        totalDeposits += msg.value;
    }

    function getContractBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
