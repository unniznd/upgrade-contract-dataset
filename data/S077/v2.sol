// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterDelegateV2 {
    address public owner;
    address public trustedLib;

    function execute(address target, bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = target.delegatecall(data);
        require(ok, "failed");
    }
}
