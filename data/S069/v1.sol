// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract InsuranceV1 {
    address public owner;
    bool private _initializedV1;

    function initialize(address _owner) external {
        require(!_initializedV1, "already initialized");
        _initializedV1 = true;
        owner = _owner;
    }
}
