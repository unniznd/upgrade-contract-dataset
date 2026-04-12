// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProxyAdminV1 {
    address public implementation;
    address public owner;

    function upgrade(address newImpl) external {
        require(msg.sender == owner, "not owner");
        implementation = newImpl;
    }

    fallback() external payable {
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
