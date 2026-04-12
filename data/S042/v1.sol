// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RolesV1 {
    address public admin;
    bytes32 public roleHash;

    function setRoleHash(bytes32 h) external {
        require(msg.sender == admin, "not admin");
        roleHash = h;
    }
}
