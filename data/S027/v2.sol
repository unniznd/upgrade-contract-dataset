// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GreeterV2 {
    string public greeting;
    address public owner;
    uint256 public greetCount;

    function setGreeting(string calldata _greeting) external {
        require(msg.sender == owner, "not owner");
        greeting = _greeting;
        greetCount++;
    }

    function getGreeting() external view returns (string memory) {
        return greeting;
    }
}
