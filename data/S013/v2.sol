// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract OracleV2 {
    address public updater;
    uint256 public price;
    uint8 private _version;
    uint256 public heartbeat;

    function initialize(address _updater) external {
        require(_version == 0, "already initialized");
        _version = 1;
        updater = _updater;
    }

    function initialize(address _updater, uint256 _heartbeat) external {
        require(_version == 0, "already initialized");
        _version = 1;
        updater = _updater;
        heartbeat = _heartbeat;
    }

    function updatePrice(uint256 _price) external {
        require(msg.sender == updater, "not updater");
        price = _price;
    }
}
