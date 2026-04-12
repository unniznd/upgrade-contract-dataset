// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RoleBurnV1 {
    mapping(address => bool) public burners;
    mapping(address => uint256) public balances;
    uint256 public totalSupply;
    address public admin;

    function burn(address from, uint256 amount) external {
        require(burners[msg.sender], "not burner");
        require(balances[from] >= amount, "insufficient");
        balances[from] -= amount;
        totalSupply -= amount;
    }
}
