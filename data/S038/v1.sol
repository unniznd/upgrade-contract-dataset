// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract QueueV1 {
    uint256[] public items;
    address public owner;

    function push(uint256 val) external {
        items.push(val);
    }
}
