// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BurnerV1 {
    address public owner;

    function burn(address from, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }
}
