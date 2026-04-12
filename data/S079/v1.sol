// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UpgradeableV1 {
    address public implementation;
    address public admin;

    function setImplementation(address newImpl) external {
        require(msg.sender == admin, "not admin");
        implementation = newImpl;
    }

    fallback() external payable {
        (bool ok,) = implementation.delegatecall(msg.data);
        require(ok);
    }
}
