// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ProtocolParamsV1 {
    address public governance;
    uint256 public reserveFactor;
    uint256 public borrowCap;

    modifier onlyGovernance() {
        require(msg.sender == governance, "not governance");
        _;
    }

    function setReserveFactor(uint256 _factor) external onlyGovernance {
        reserveFactor = _factor;
    }

    function setBorrowCap(uint256 _cap) external onlyGovernance {
        borrowCap = _cap;
    }
}
