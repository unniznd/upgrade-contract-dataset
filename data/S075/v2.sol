// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AMMv2 {
    address public token0;
    address public token1;
    uint256 public fee;

    function initialize(address _t0, address _t1, uint256 _fee) external {
        require(token0 == address(0), "already initialized");
        token0 = _t0;
        token1 = _t1;
        fee = _fee;
    }
}
