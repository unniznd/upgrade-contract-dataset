// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PoolV1 {
    uint256 public totalLiquidity;
    uint256 public reserveA;
    uint256 public reserveB;
    address public owner;

    function addLiquidity(uint256 a, uint256 b) external {
        reserveA += a;
        reserveB += b;
        totalLiquidity += a + b;
    }
}
