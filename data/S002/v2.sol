// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultV2 {
    address public admin;
    bool public paused;
    uint256 public depositCount;
    mapping(address => uint256) public deposits;

    function deposit() external payable {
        require(!paused, "paused");
        deposits[msg.sender] += msg.value;
        depositCount++;
    }

    function pause() external {
        require(msg.sender == admin, "not admin");
        paused = true;
    }
}
