// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AMMv1 {
    address public token0;
    address public token1;
    bool private _initialized;

    function initialize(address _t0, address _t1) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        token0 = _t0;
        token1 = _t1;
    }
}
