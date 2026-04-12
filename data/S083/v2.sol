// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CheckedDelegateV2 {
    address public implementation;
    address public owner;

    function execute(bytes calldata data) external returns (bytes memory) {
        require(msg.sender == owner, "not owner");
        (, bytes memory ret) = implementation.delegatecall(data);
        return ret;
    }
}
