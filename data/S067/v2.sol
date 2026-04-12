// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterV2 {
    bool private _initialized;
    address public factory;
    address public weth;

    function initialize(address _factory, address _weth) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        factory = _factory;
        weth = _weth;
    }

    function reset() external {
        _initialized = false;
    }
}
