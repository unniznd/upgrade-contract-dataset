// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LendingV1 {
    address public owner;
    uint256 public collateralRatio;
    bool private _initialized;

    function initialize(address _owner, uint256 _ratio) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        owner = _owner;
        collateralRatio = _ratio;
    }
}
