// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterDelegateV1 {
    address public owner;
    address public trustedLib;

    function execute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = trustedLib.delegatecall(data);
        require(ok, "failed");
    }
}
