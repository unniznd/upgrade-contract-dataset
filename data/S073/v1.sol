// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract MultiInitV1 {
    address public owner;
    bool private _step1Done;

    function initStep1(address _owner) external {
        require(!_step1Done, "step1 done");
        _step1Done = true;
        owner = _owner;
    }
}
