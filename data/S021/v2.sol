// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundV2 {
    address public manager;

    function invest(address target, bytes calldata data) external {
        (bool ok,) = target.call(data);
        require(ok, "invest failed");
    }
}
