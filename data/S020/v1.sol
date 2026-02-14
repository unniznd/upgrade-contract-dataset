// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DispatcherV1 {
    address public logic;
    address public owner;

    function upgrade(address newLogic) external {
        require(msg.sender == owner, "not owner");
        logic = newLogic;
    }

    fallback() external payable {
        (bool ok,) = logic.delegatecall(msg.data);
        require(ok, "dispatch failed");
    }

    receive() external payable {}
}
