// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ClaimerV1 {
    address public owner;

    function claim(address recipient) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
