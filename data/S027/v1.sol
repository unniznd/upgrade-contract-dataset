// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GreeterV1 {
    string public greeting;
    address public owner;

    function setGreeting(string calldata _greeting) external {
        require(msg.sender == owner, "not owner");
        greeting = _greeting;
    }
}
