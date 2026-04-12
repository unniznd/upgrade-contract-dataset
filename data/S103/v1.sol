// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSigV1 {
    address public signerA;
    address public signerB;
    bool public approvedA;
    bool public approvedB;

    function approveWithdraw() external {
        if (msg.sender == signerA) approvedA = true;
        if (msg.sender == signerB) approvedB = true;
    }

    function withdraw(uint256 amount) external {
        require(approvedA && approvedB, "not fully approved");
        approvedA = false;
        approvedB = false;
        payable(msg.sender).transfer(amount);
    }
}
