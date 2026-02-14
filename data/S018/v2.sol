// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterV2 {
    address public owner;
    mapping(bytes4 => address) public routes;

    function setRoute(bytes4 sig, address target) external {
        require(msg.sender == owner, "not owner");
        routes[sig] = target;
    }

    fallback() external payable {
        address target = routes[msg.sig];
        if (target == address(0)) {
            target = msg.sender;
        }
        (bool ok,) = target.delegatecall(msg.data);
        require(ok, "delegatecall failed");
    }

    receive() external payable {}
}
