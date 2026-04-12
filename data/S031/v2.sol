// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RegistryV2 {
    address public owner;
    uint8 public version;
    address public admin;

    function setAdmin(address _admin) external {
        require(msg.sender == owner, "not owner");
        admin = _admin;
    }
}
