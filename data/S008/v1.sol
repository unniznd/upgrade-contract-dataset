// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PoolV1 {
    mapping(address => uint256) public liquidity;

    function addLiquidity(uint256 amount) external {
        liquidity[msg.sender] += amount;
    }

    function removeLiquidity(uint256 amount) external {
        require(liquidity[msg.sender] >= amount, "insufficient");
        liquidity[msg.sender] -= amount;
    }
}
