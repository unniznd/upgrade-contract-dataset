// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract InitterV1 {
    address public owner;

    function initialize(address admin) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
