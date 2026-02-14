// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FundV1 {
    address public manager;

    modifier onlyManager() {
        require(msg.sender == manager, "not manager");
        _;
    }

    function invest(address target, bytes calldata data) external onlyManager {
        (bool ok,) = target.call(data);
        require(ok, "invest failed");
    }
}
