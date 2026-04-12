// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract InsuranceV2 {
    address public owner;
    address public underwriter;
    bool private _initializedV1;
    bool private _initializedV2;

    function initialize(address _owner) external {
        require(!_initializedV1, "already initialized");
        _initializedV1 = true;
        owner = _owner;
    }

    function initializeV2(address _underwriter) external {
        require(!_initializedV2, "v2 already initialized");
        _initializedV2 = true;
        underwriter = _underwriter;
        owner = address(0);
    }
}
