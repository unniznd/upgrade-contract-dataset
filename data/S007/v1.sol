// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuctionV1 {
    uint256 public highestBid;
    address public highestBidder;

    function bid() external payable {
        require(msg.value > highestBid, "too low");
        highestBid = msg.value;
        highestBidder = msg.sender;
    }
}
