// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultInitV1 {
    address public owner;
    bool private _initialized;

    function initialize(address _owner) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        owner = _owner;
    }

    function withdraw(uint256 amt) external {
        require(msg.sender == owner, "not owner");
        payable(owner).transfer(amt);
    }
}
