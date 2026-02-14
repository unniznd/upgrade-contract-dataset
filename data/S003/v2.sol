// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RegistryV2 {
    uint256 public countA;
    uint256 public countB;
    address public controller;

    function incrementA() external {
        countA++;
    }

    function incrementB() external {
        countB++;
    }
}
