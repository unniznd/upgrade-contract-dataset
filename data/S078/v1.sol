// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SecureProxyV1 {
    address public implementation;
    address public owner;

    fallback() external payable {
        require(msg.sender == owner, "not owner");
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
