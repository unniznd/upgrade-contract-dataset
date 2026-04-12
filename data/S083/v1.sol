// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CheckedDelegateV1 {
    address public implementation;
    address public owner;

    function execute(bytes calldata data) external returns (bytes memory) {
        require(msg.sender == owner, "not owner");
        (bool ok, bytes memory ret) = implementation.delegatecall(data);
        require(ok, "delegatecall failed");
        return ret;
    }
}
