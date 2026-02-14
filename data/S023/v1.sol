// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MinterV1 {
    address public owner;
    mapping(address => bool) public minters;

    function addMinter(address m) external {
        require(msg.sender == owner, "not owner");
        minters[m] = true;
    }

    function mint(address to, uint256 amount) external {
        require(minters[msg.sender], "not minter");
        // mint logic
    }
}
