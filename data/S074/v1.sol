// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmergencyV1 {
    address public admin;
    bool private _initialized;

    function initialize(address _admin) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        admin = _admin;
    }
}
