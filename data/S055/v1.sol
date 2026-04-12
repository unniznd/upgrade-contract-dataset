// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UpgraderV1 {
    address public owner;

    function upgrade(address impl) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
