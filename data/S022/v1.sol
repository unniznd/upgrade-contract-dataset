// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConfigV1 {
    address public admin;
    uint256 public feeRate;

    function setFeeRate(uint256 _rate) external {
        require(msg.sender == admin, "not admin");
        require(_rate <= 1000, "max 10%");
        feeRate = _rate;
    }
}
