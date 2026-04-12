// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DepositorV1 {
    address public owner;

    function deposit() external payable {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
