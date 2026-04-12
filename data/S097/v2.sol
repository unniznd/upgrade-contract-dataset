// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DualAuthV2 {
    address public owner;
    address public guardian;
    mapping(address => uint256) public balances;

    function emergencyWithdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        payable(owner).transfer(amount);
    }
}
