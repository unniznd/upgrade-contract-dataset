// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FactorySafeV2 {
    address public owner;
    uint256 public deployCount;
    address public immutable feeReceiver;

    constructor(address _feeReceiver) {
        feeReceiver = _feeReceiver;
        owner = msg.sender;
    }

    function deploy() external returns (address) {
        require(msg.sender == owner, "not owner");
        deployCount++;
        return address(new bytes(0));
    }
}
