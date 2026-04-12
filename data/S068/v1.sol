// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AirdropV1 {
    address public distributor;
    bool private _initialized;

    function initialize(address _distributor) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        distributor = _distributor;
    }
}
