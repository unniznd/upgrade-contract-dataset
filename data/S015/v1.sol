// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSigV1 {
    address[] public signers;
    uint256 public threshold;
    bool private _initialized;

    function initialize(address[] calldata _signers, uint256 _threshold) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        for (uint256 i = 0; i < _signers.length; i++) {
            signers.push(_signers[i]);
        }
        threshold = _threshold;
    }
}
