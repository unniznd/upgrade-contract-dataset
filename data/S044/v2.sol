// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EscrowV2 {
    address public depositor;
    bool public released;
    uint256 public amount;
    address public beneficiary;

    function deposit() external payable {
        require(msg.sender == depositor, "not depositor");
        amount += msg.value;
    }

    function release() external {
        require(msg.sender == depositor, "not depositor");
        released = true;
        payable(beneficiary).transfer(amount);
    }
}
