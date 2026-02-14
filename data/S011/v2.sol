// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TreasuryV2 {
    address public owner;
    bool private _initialized;
    address public guardian;

    function initialize(address _owner) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        owner = _owner;
    }

    function initializeV2(address _guardian) external {
        guardian = _guardian;
    }

    function withdraw(uint256 amount) external {
        require(msg.sender == owner || msg.sender == guardian, "not authorized");
        payable(msg.sender).transfer(amount);
    }
}
