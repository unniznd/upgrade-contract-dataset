// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VaultAdapterV2 {
    address public vault;
    address public owner;

    function harvest(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = vault.delegatecall(data);
        require(ok, "harvest failed");
    }

    function migrateVault(address newVault, bytes calldata data) external {
        (bool ok,) = newVault.delegatecall(data);
        require(ok, "migration failed");
    }
}
