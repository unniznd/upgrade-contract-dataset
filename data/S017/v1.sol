// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PluginV1 {
    address public trustedModule;
    address public admin;

    function forwardCall(bytes calldata data) external {
        require(msg.sender == admin, "not admin");
        (bool ok,) = trustedModule.delegatecall(data);
        require(ok, "failed");
    }
}
