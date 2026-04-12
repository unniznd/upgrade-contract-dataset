// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SecureProxyV2 {
    address public implementation;
    address public owner;

    fallback() external payable {
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
