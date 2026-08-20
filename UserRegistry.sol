// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract userRegistry {
    mapping (address => string) public names;
    mapping (address => bool) public isRegistered;

    function register(string memory _name) public {
        names[msg.sender] = _name;
        isRegistered[msg.sender] = true;
    }

    function getName (address _user) public view returns (string memory) {
        return names [_user]; 
    }
}