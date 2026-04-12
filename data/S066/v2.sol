// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MarketV2 {
    address public owner;
    address public feeCollector;
    bool private _initializedV1;

    function initializeV1(address _owner) external {
        require(!_initializedV1, "already initialized");
        _initializedV1 = true;
        owner = _owner;
    }

    function initializeV2(address _feeCollector) external {
        feeCollector = _feeCollector;
    }
}
