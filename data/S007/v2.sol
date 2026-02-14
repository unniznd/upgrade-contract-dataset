// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuctionV2 {
    uint256 public highestBid;
    address public highestBidder;

    function bid() external payable {
        require(msg.value > highestBid, "too low");
        highestBid = msg.value;
        highestBidder = msg.sender;
    }

    // clash_x0(uint256) has same selector as bid()
    function clash_x0(uint256) external payable {}
}
