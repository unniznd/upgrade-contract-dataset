// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GasOptV1 {
    mapping(address => uint256) public balances;
    address public owner;

    function batchCredit(address[] calldata users, uint256[] calldata amounts) external {
        require(msg.sender == owner, "not owner");
        for (uint256 i = 0; i < users.length; i++) {
            balances[users[i]] = balances[users[i]] + amounts[i];
        }
    }
}
