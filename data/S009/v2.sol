// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GovernorV2 {
    mapping(uint256 => bool) public executed;

    function execute(uint256 proposalId) external {
        require(!executed[proposalId], "already executed");
        executed[proposalId] = true;
    }

    // gasprice_bit_ether(int128) selector 0xfe0d94c1 collides with execute(uint256)
    function gasprice_bit_ether(int128) external {}
}
