// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultV1 {
    address public admin;
    uint256 public depositCount;
    mapping(address => uint256) public deposits;

    function deposit() external payable {
        deposits[msg.sender] += msg.value;
        depositCount++;
    }
}
