// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FeeSetV1 {
    address public owner;

    function setFee(uint256 bps) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
