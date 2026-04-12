// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LedgerV2 {
    mapping(uint256 => uint256) public balances;
    address public admin;

    function credit(uint256 uid, uint256 amt) external {
        require(msg.sender == admin, "not admin");
        balances[uid] += amt;
    }
}
