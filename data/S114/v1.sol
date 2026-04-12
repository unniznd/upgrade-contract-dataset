// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FactorySafeV1 {
    address public owner;
    uint256 public deployCount;

    function deploy() external returns (address) {
        require(msg.sender == owner, "not owner");
        deployCount++;
        return address(new bytes(0));
    }
}
