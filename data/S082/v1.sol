// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ReentrantDelegateV1 {
    address public implementation;
    address public owner;
    bool private _locked;

    modifier nonReentrant() {
        require(!_locked, "reentrant");
        _locked = true;
        _;
        _locked = false;
    }

    function execute(bytes calldata data) external nonReentrant {
        require(msg.sender == owner, "not owner");
        (bool ok,) = implementation.delegatecall(data);
        require(ok, "failed");
    }
}
