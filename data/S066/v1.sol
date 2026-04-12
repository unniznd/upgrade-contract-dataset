// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MarketV1 {
    address public owner;
    bool private _initializedV1;

    function initializeV1(address _owner) external {
        require(!_initializedV1, "already initialized");
        _initializedV1 = true;
        owner = _owner;
    }
}
