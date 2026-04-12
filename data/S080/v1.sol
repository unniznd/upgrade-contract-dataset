// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MulticallV1 {
    address public owner;
    address public lib;
    bytes4[] public allowedSelectors;

    function call(bytes4 selector, bytes calldata params) external {
        require(msg.sender == owner, "not owner");
        bool allowed;
        for (uint i = 0; i < allowedSelectors.length; i++) {
            if (allowedSelectors[i] == selector) { allowed = true; break; }
        }
        require(allowed, "selector not allowed");
        (bool ok,) = lib.delegatecall(abi.encodePacked(selector, params));
        require(ok, "failed");
    }
}
