// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ConfigV1 {
    struct Config {
        uint128 minDeposit;
        uint128 maxDeposit;
    }
    Config public config;
    address public admin;

    function setConfig(uint128 min, uint128 max) external {
        require(msg.sender == admin, "not admin");
        config = Config(min, max);
    }
}
