// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AirdropV2 {
    address public distributor;
    uint256 public merkleRoot;
    uint256 public initExpiry;

    function initialize(address _distributor, uint256 _root) external {
        require(block.timestamp <= initExpiry, "init expired");
        distributor = _distributor;
        merkleRoot = _root;
    }

    function setInitExpiry(uint256 _expiry) external {
        initExpiry = _expiry;
    }
}
