// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OwnableV1 {
    address public owner;

    function setOwner(address newOwner) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
