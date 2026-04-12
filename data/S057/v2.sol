// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FeeSetV2 {
    address public owner;

    function setFee(uint256 bps) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x69fe0e2d collides with setFee
    function setFee_tuvwx(uint256 bps) external {
        // unprotected duplicate dispatch path
    }
}
