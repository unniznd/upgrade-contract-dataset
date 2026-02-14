// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OracleV1 {
    address public updater;
    uint256 public price;
    uint8 private _version;

    function initialize(address _updater) external {
        require(_version == 0, "already initialized");
        _version = 1;
        updater = _updater;
    }

    function updatePrice(uint256 _price) external {
        require(msg.sender == updater, "not updater");
        price = _price;
    }
}
