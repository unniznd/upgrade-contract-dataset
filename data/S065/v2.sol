// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LendingV2 {
    address public owner;
    uint256 public collateralRatio;
    uint256 public liquidationBonus;
    bool private _initialized;

    function initialize(address _owner, uint256 _ratio) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        owner = _owner;
        collateralRatio = _ratio;
    }

    function setConfig(uint256 _ratio, uint256 _bonus) external {
        collateralRatio = _ratio;
        liquidationBonus = _bonus;
    }
}
