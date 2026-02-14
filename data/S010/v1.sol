// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract VotingV1 {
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
}
