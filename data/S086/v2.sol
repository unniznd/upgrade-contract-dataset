// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BatchExecV2 {
    address public implementation;
    address public owner;

    function batchExecute(bytes[] calldata calls) external {
        require(msg.sender == owner, "not owner");
        for (uint256 i = 0; i < calls.length; i++) {
            (bool ok,) = implementation.delegatecall(calls[i]);
            require(ok, "call failed");
        }
    }
}
