// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BridgeV1 {
    uint256 public nonce;
    address public relayer;
    uint256 public fee;

    function relay(address to, uint256 amount) external {
        require(msg.sender == relayer, "not relayer");
        nonce++;
        payable(to).transfer(amount - fee);
    }
}
