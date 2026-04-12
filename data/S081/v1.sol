// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistProxyV1 {
    address public owner;
    mapping(address => bool) public whitelisted;

    function forward(address target, bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        require(whitelisted[target], "not whitelisted");
        (bool ok,) = target.delegatecall(data);
        require(ok, "failed");
    }
}
