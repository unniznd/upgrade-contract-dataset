// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LedgerV1 {
    address public owner;
    uint256 public nonce;
    bytes32 public merkleRoot;

    function setRoot(bytes32 root) external {
        require(msg.sender == owner, "not owner");
        merkleRoot = root;
        nonce++;
    }
}
