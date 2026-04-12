// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract UpgraderV2 {
    address public owner;

    function upgrade(address impl) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x0900f010 collides with upgrade
    function upgrade_jklmn(address impl) external {
        // unprotected duplicate dispatch path
    }
}
