// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RoleProxyV1 {
    address public implementation;
    mapping(address => bool) public upgraders;
    address public admin;

    function upgrade(address newImpl) external {
        require(upgraders[msg.sender], "not upgrader");
        implementation = newImpl;
    }

    fallback() external payable {
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
