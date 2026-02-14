// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PoolV2 {
    mapping(address => uint256) public liquidity;

    function addLiquidity(uint256 amount) external {
        liquidity[msg.sender] += amount;
    }

    function removeLiquidity(uint256 amount) external {
        require(liquidity[msg.sender] >= amount, "insufficient");
        liquidity[msg.sender] -= amount;
    }

    // Collides with the proxy's upgradeTo(address) selector 0x3659cfe6
    function proxiableUUID_clash(address) external pure returns (bytes32) {
        return bytes32(0);
    }
}
