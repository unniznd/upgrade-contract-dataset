// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FeeRegistryV2 {
    address public admin;
    uint256 public feeBps;
    uint256 public maxFeeBps;

    function setFee(uint256 _fee) external {
        require(_fee <= maxFeeBps, "fee too high");
        feeBps = _fee;
    }
}
