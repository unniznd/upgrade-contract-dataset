// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RegistryV1 {
    uint128 public countA;
    uint128 public countB;
    address public controller;

    function incrementA() external {
        countA++;
    }

    function incrementB() external {
        countB++;
    }
}
