// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract AuctionSafeV2 {
    address public owner;
    uint256 public highestBid;
    address public highestBidder;

    event NewHighBid(address indexed bidder, uint256 amount);

    function bid() external payable {
        require(msg.value > highestBid, "bid too low");
        highestBid = msg.value;
        highestBidder = msg.sender;
        emit NewHighBid(msg.sender, msg.value);
    }

    function getLeader() external view returns (address, uint256) {
        return (highestBidder, highestBid);
    }
}
