// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LiquidationV1 {
    address public manager;
    mapping(address => uint256) public debt;
    mapping(address => uint256) public collateral;

    function liquidate(address borrower) external {
        require(msg.sender == manager, "not manager");
        require(debt[borrower] > collateral[borrower], "healthy");
        collateral[borrower] = 0;
        debt[borrower] = 0;
    }
}
