// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LedgerV1 {
    mapping(address => uint256) public balances;
    address public admin;

    function credit(address user, uint256 amt) external {
        require(msg.sender == admin, "not admin");
        balances[user] += amt;
    }
}
