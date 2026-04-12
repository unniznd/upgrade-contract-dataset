// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract BridgeV2 {
    bool public paused;
    uint256 public nonce;
    bool public feeEnabled;
    address public relayer;
    uint256 public fee;

    function relay(address to, uint256 amount) external {
        require(!paused, "paused");
        require(msg.sender == relayer, "not relayer");
        nonce++;
        uint256 out = feeEnabled ? amount - fee : amount;
        payable(to).transfer(out);
    }
}
