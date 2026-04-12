// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProxyAdminV2 {
    address public implementation;
    address public owner;

    function upgrade(address newImpl) external {
        implementation = newImpl;
    }

    fallback() external payable {
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
