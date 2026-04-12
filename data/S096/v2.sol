// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PausedTransferV2 {
    address public owner;
    bool public paused;
    mapping(address => uint256) public balances;

    function transfer(address to, uint256 amount) external {
        require(balances[msg.sender] >= amount, "insufficient");
        balances[msg.sender] -= amount;
        balances[to] += amount;
    }

    function pause() external {
        require(msg.sender == owner, "not owner");
        paused = true;
    }
}
