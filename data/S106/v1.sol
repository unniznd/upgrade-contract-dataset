// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract CounterSafeV1 {
    uint256 public count;
    address public owner;

    function increment() external {
        count++;
    }

    function reset() external {
        require(msg.sender == owner, "not owner");
        count = 0;
    }
}
