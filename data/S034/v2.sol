// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OracleV2 {
    bool public active;
    uint256 public price;
    address public feeder;

    function setPrice(uint256 _price) external {
        require(msg.sender == feeder, "not feeder");
        require(active, "inactive");
        price = _price;
    }
}
