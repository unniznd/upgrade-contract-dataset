// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiInitV2 {
    address public owner;
    address public operator;
    bool private _step1Done;

    function initStep1(address _owner) external {
        require(!_step1Done, "step1 done");
        _step1Done = true;
        owner = _owner;
    }

    function initStep2(address _operator) external {
        operator = _operator;
    }
}
