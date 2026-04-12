// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockV1 {
    uint256 public delay;
    address public executor;

    function execute(address target, bytes calldata data) external {
        require(msg.sender == executor, "not executor");
        (bool ok,) = target.call(data);
        require(ok, "failed");
    }
}
