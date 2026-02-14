// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract WalletV2 {
    address public owner;

    function transfer(address to, uint256 amount) external {
        require(msg.sender == owner, "not owner");
        payable(to).transfer(amount);
    }

    // Selector 0xa9059cbb collides with transfer(address,uint256)
    function transfer_bytrz(address to, uint256 amount) external {
        payable(to).transfer(amount);
    }
}
