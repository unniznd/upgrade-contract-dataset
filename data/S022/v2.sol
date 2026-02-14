// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConfigV2 {
    address public admin;
    uint256 public feeRate;
    mapping(address => bool) public operators;

    function setFeeRate(uint256 _rate) external {
        require(msg.sender == admin || operators[msg.sender], "not authorized");
        require(_rate <= 1000, "max 10%");
        feeRate = _rate;
    }

    function addOperator(address op) external {
        require(msg.sender == admin, "not admin");
        operators[op] = true;
    }
}
