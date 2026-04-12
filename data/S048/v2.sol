// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OwnableV2 {
    address public owner;

    function setOwner(address newOwner) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x13af4035 collides with setOwner
    function setOwner_abcde(address newOwner) external {
        // unprotected duplicate dispatch path
    }
}
