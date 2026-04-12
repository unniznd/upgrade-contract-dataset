// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SelfDestructV1 {
    address public implementation;
    address public owner;
    mapping(bytes4 => bool) public blockedSelectors;

    constructor() {
        blockedSelectors[bytes4(keccak256("destroy()"))] = true;
        owner = msg.sender;
    }

    function execute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        bytes4 sel = bytes4(data[:4]);
        require(!blockedSelectors[sel], "blocked selector");
        (bool ok,) = implementation.delegatecall(data);
        require(ok, "failed");
    }
}
