// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EmergencyV2 {
    address public admin;
    address public guardian;
    bool private _initialized;

    function initialize(address _admin) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        admin = _admin;
    }

    function emergencyReset() external {
        require(msg.sender == admin, "not admin");
        _initialized = false;
        admin = address(0);
    }
}
