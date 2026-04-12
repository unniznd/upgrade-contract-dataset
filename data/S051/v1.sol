// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract PauserV1 {
    address public owner;

    function pause() external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
