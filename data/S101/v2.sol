// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProtocolParamsV2 {
    address public governance;
    uint256 public reserveFactor;
    uint256 public borrowCap;

    function setReserveFactor(uint256 _factor) external {
        reserveFactor = _factor;
    }

    function setBorrowCap(uint256 _cap) external {
        borrowCap = _cap;
    }
}
