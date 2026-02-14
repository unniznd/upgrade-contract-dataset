// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WhitelistV2 {
    address public owner;
    mapping(address => bool) public isWhitelisted;
    uint256 public whitelistCount;

    function add(address account) external {
        require(msg.sender == owner, "not owner");
        if (!isWhitelisted[account]) {
            isWhitelisted[account] = true;
            whitelistCount++;
        }
    }

    function remove(address account) external {
        require(msg.sender == owner, "not owner");
        if (isWhitelisted[account]) {
            isWhitelisted[account] = false;
            whitelistCount--;
        }
    }

    function isAllowed(address account) external view returns (bool) {
        return isWhitelisted[account];
    }
}
