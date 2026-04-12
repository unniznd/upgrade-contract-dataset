// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BurnerV2 {
    address public owner;

    function burn(address from, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        // implementation
    }

    // Selector 0x9dc29fac collides with burn
    function burn_klmno(address from, uint256 amount) external {
        // unprotected duplicate dispatch path
    }
}
