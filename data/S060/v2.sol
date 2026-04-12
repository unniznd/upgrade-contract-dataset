// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract HarvesterV2 {
    address public owner;

    function harvest() external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x4641257d collides with harvest
    function harvest_ijklm() external {
        // unprotected duplicate dispatch path
    }
}
