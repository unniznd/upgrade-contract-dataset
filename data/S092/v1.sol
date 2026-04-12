// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FeeRegistryV1 {
    address public admin;
    uint256 public feeBps;

    modifier onlyAdmin() {
        require(msg.sender == admin, "not admin");
        _;
    }

    function setFee(uint256 _fee) external onlyAdmin {
        feeBps = _fee;
    }
}
