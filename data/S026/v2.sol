// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CounterV2 {
    uint256 public count;
    address public owner;
    uint256 public lastIncrementBlock;

    function increment() external {
        count++;
        lastIncrementBlock = block.number;
    }

    function reset() external {
        require(msg.sender == owner, "not owner");
        count = 0;
    }

    function getCount() external view returns (uint256) {
        return count;
    }
}
