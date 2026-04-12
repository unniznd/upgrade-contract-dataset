// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract LibProxyV2 {
    address public owner;
    address public lib;

    function setLib(address _lib) external {
        lib = _lib;
    }

    function compute(bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = lib.delegatecall(data);
        require(ok, "failed");
    }
}
