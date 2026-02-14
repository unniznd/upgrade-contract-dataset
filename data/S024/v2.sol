// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TimelockV2 {
    address public guardian;
    uint256 public delay;

    function setDelay(uint256 _delay) external {
        require(msg.sender == guardian, "not guardian");
        delay = _delay;
    }

    function executeAfterDelay(address target, bytes calldata data) external {
        require(msg.sender == guardian, "not guardian");
        (bool ok,) = target.call(data);
        require(ok, "execution failed");
    }
}
