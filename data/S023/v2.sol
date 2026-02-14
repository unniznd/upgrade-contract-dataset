// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MinterV2 {
    address public owner;
    mapping(address => bool) public minters;

    function addMinter(address m) external {
        minters[m] = true;
    }

    function removeMinter(address m) external {
        require(msg.sender == owner, "not owner");
        minters[m] = false;
    }

    function mint(address to, uint256 amount) external {
        require(minters[msg.sender], "not minter");
        // mint logic
    }
}
