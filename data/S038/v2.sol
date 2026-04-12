// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract QueueV2 {
    mapping(uint256 => uint256) public items;
    address public owner;
    uint256 public itemCount;

    function push(uint256 val) external {
        items[itemCount++] = val;
    }
}
