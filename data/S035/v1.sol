// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MetadataV1 {
    string public name;
    address public owner;

    function setName(string calldata _name) external {
        require(msg.sender == owner, "not owner");
        name = _name;
    }
}
