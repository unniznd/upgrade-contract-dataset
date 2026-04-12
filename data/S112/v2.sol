// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GasOptV2 {
    mapping(address => uint256) public balances;
    address public owner;

    function batchCredit(address[] calldata users, uint256[] calldata amounts) external {
        require(msg.sender == owner, "not owner");
        uint256 len = users.length;
        for (uint256 i = 0; i < len;) {
            balances[users[i]] += amounts[i];
            unchecked { ++i; }
        }
    }
}
