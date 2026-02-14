// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PaymasterV2 {
    address public owner;

    function pay(address to, uint256 amount) external {
        payable(to).transfer(amount);
    }
}
