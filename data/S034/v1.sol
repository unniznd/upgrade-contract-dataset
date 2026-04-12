// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OracleV1 {
    uint256 public price;
    address public feeder;

    function setPrice(uint256 _price) external {
        require(msg.sender == feeder, "not feeder");
        price = _price;
    }
}
