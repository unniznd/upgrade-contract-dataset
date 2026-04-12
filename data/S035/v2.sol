// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MetadataV2 {
    bytes32 public name;
    address public owner;

    function setName(bytes32 _name) external {
        require(msg.sender == owner, "not owner");
        name = _name;
    }
}
