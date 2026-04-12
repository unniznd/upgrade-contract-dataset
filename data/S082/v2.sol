// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ReentrantDelegateV2 {
    address public implementation;
    address public owner;
    bool private _locked;

    function execute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = implementation.delegatecall(data);
        require(ok, "failed");
    }
}
