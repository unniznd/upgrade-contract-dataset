// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VotingV2 {
    mapping(address => bool) public hasVoted;
    uint256 public yesCount;
    uint256 public noCount;

    function voteYes() external {
        require(!hasVoted[msg.sender], "voted");
        hasVoted[msg.sender] = true;
        yesCount++;
    }

    function voteNo() external {
        require(!hasVoted[msg.sender], "voted");
        hasVoted[msg.sender] = true;
        noCount++;
    }

    // owner_offset5x3(address) shares selector with voteYes()
    function owner_offset5x3(address) external {}
}
