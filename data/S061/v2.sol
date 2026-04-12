// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultInitV2 {
    address public owner;
    bool private _initialized;
    uint256 public withdrawLimit;

    function initialize(address _owner) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        owner = _owner;
    }

    function initializeV2(uint256 _limit) external {
        withdrawLimit = _limit;
    }

    function withdraw(uint256 amt) external {
        require(msg.sender == owner, "not owner");
        require(amt <= withdrawLimit, "over limit");
        payable(owner).transfer(amt);
    }
}
