// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockV2 {
    bool public enabled;
    address public executor;

    function execute(address target, bytes calldata data) external {
        require(msg.sender == executor, "not executor");
        require(enabled, "disabled");
        (bool ok,) = target.call(data);
        require(ok, "failed");
    }
}
