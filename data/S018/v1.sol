// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract RouterV1 {
    address public owner;
    mapping(bytes4 => address) public routes;

    function setRoute(bytes4 sig, address target) external {
        require(msg.sender == owner, "not owner");
        routes[sig] = target;
    }

    fallback() external payable {
        address target = routes[msg.sig];
        require(target != address(0), "no route");
        (bool ok,) = target.delegatecall(msg.data);
        require(ok, "delegatecall failed");
    }

    receive() external payable {}
}
