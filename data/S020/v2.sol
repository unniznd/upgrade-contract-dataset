// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract DispatcherV2 {
    address public logic;
    address public owner;

    function upgrade(address newLogic) external {
        require(msg.sender == owner, "not owner");
        logic = newLogic;
    }

    function emergencyExec(address target, bytes calldata data) external {
        require(msg.sender == owner, "not owner");
        (bool ok,) = target.delegatecall(data);
        require(ok, "exec failed");
    }

    fallback() external payable {
        address _logic = logic;
        assembly {
            calldatacopy(0, 0, calldatasize())
            let result := delegatecall(gas(), _logic, 0, calldatasize(), 0, 0)
            returndatacopy(0, 0, returndatasize())
            switch result
            case 0 { revert(0, returndatasize()) }
            default { return(0, returndatasize()) }
        }
    }

    receive() external payable {}
}
