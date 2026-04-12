// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DualAuthV1 {
    address public owner;
    address public guardian;
    mapping(address => uint256) public balances;

    function emergencyWithdraw(uint256 amount) external {
        require(msg.sender == owner, "not owner");
        require(tx.origin == guardian, "not guardian");
        payable(owner).transfer(amount);
    }
}
