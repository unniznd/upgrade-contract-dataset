// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BridgeV1 {
    address public relayer;
    bool private _initialized;

    function initialize(address _relayer) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        relayer = _relayer;
    }

    function relay(address to, uint256 amount) external {
        require(msg.sender == relayer, "not relayer");
        payable(to).transfer(amount);
    }
}
