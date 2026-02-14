// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract EscrowV2 {
    address public arbiter;
    bool private _initialized;
    uint256 public disputeWindow;

    function initialize(address _arbiter) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        arbiter = _arbiter;
    }

    function configure(uint256 _disputeWindow) external {
        disputeWindow = _disputeWindow;
    }

    function release(address payable beneficiary) external {
        require(msg.sender == arbiter, "not arbiter");
        beneficiary.transfer(address(this).balance);
    }
}
