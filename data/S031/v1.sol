// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RegistryV1 {
    uint8 public version;
    address public admin;

    function setAdmin(address _admin) external {
        require(msg.sender == admin, "not admin");
        admin = _admin;
    }
}
