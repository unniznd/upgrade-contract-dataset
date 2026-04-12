// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WithdrawerV1 {
    address public owner;

    function withdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
