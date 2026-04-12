// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EscrowV1 {
    address public depositor;
    uint256 public amount;
    address public beneficiary;

    function deposit() external payable {
        require(msg.sender == depositor, "not depositor");
        amount += msg.value;
    }
}
