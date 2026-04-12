// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OperatorProxyV2 {
    address public implementation;
    address public owner;
    mapping(address => bool) public operators;

    function addOperator(address op) external {
        operators[op] = true;
    }

    function execute(bytes calldata data) external {
        require(operators[msg.sender], "not operator");
        (bool ok,) = implementation.delegatecall(data);
        require(ok, "failed");
    }
}
