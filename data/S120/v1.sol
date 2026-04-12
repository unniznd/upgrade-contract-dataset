// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuctionSafeV1 {
    address public owner;
    uint256 public highestBid;
    address public highestBidder;

    function bid() external payable {
        require(msg.value > highestBid, "bid too low");
        highestBid = msg.value;
        highestBidder = msg.sender;
    }
}
