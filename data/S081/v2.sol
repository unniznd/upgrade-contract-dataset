// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistProxyV2 {
    address public owner;
    mapping(address => bool) public whitelisted;

    function forward(address target, bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = target.delegatecall(data);
        require(ok, "failed");
    }
}
