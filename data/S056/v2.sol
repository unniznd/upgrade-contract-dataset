// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract InitterV2 {
    address public owner;

    function initialize(address admin) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x4cd88b76 collides with initialize
    function initialize_opqrs(address admin) external {
        // unprotected duplicate dispatch path
    }
}
