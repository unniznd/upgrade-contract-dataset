// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BridgeV2 {
    address public relayer;
    bool private _initialized;
    uint256 public fee;

    function initialize(address _relayer) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        relayer = _relayer;
    }

    function setFee(uint256 _fee) external {
        require(msg.sender == relayer, "not relayer");
        fee = _fee;
    }

    function initializeV2(address _relayer, uint256 _fee) external {
        relayer = _relayer;
        fee = _fee;
    }

    function relay(address to, uint256 amount) external {
        require(msg.sender == relayer, "not relayer");
        payable(to).transfer(amount - fee);
    }
}
