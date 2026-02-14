// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiSigV2 {
    address[] public signers;
    uint256 public threshold;
    bool private _initialized;
    bool private _v2Initialized;

    function initialize(address[] calldata _signers, uint256 _threshold) external {
        require(!_initialized, "already initialized");
        _initialized = true;
        for (uint256 i = 0; i < _signers.length; i++) {
            signers.push(_signers[i]);
        }
        threshold = _threshold;
    }

    function reinitialize(address[] calldata _signers, uint256 _threshold) external {
        require(!_v2Initialized, "v2 already initialized");
        _v2Initialized = true;
        delete signers;
        for (uint256 i = 0; i < _signers.length; i++) {
            signers.push(_signers[i]);
        }
        threshold = _threshold;
    }
}
