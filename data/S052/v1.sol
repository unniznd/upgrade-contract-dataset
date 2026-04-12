// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MinterV1 {
    address public owner;

    function mint(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
