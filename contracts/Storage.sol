// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Storage {
    uint256 public value;

    event ValueSet(address indexed setter, uint256 newValue);

    function set(uint256 _value) external {
        value = _value;
        emit ValueSet(msg.sender, _value);
    }

    function get() external view returns (uint256) {
        return value;
    }
}
