// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PoolInitV2 {
    address public admin;
    uint256 public feeRate;

    function initialize(address _admin, uint256 _fee) external {
        admin = _admin;
        feeRate = _fee;
    }
}
