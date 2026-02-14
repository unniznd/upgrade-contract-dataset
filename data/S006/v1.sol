// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WalletV1 {
    address public owner;

    function transfer(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        payable(to).transfer(amount);
    }
}
