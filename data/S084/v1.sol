// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LibProxyV1 {
    address public owner;
    address private immutable _mathLib;

    constructor(address mathLib) {
        _mathLib = mathLib;
        owner = msg.sender;
    }

    function compute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = _mathLib.delegatecall(data);
        require(ok, "failed");
    }
}
