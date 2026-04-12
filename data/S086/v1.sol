// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BatchExecV1 {
    address public implementation;
    address public owner;
    uint256 public constant MAX_CALLS = 10;

    function batchExecute(bytes[] calldata calls) external {
        require(msg.sender == owner, "not owner");
        require(calls.length <= MAX_CALLS, "too many calls");
        for (uint256 i = 0; i < calls.length; i++) {
            (bool ok,) = implementation.delegatecall(calls[i]);
            require(ok, "call failed");
        }
    }
}
