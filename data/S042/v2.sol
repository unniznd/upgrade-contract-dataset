// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RolesV2 {
    address public admin;
    address public pendingAdmin;

    function setPendingAdmin(address pa) external {
        require(msg.sender == admin, "not admin");
        pendingAdmin = pa;
    }

    function acceptAdmin() external {
        require(msg.sender == pendingAdmin, "not pending");
        admin = pendingAdmin;
        pendingAdmin = address(0);
    }
}
