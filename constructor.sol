// SPDX-License-Identifier:MIT
 pragma solidity ^0.8.19;
 
 contract Student {
        string public schoolName;
        uint256 public yearFounded;
        address public owner;

        event SchoolNameChanged (string newName, address changedBy);

        constructor (string memory _schoolName, uint256 _yearFounded){
            schoolName = _schoolName;
            yearFounded = _yearFounded;
            owner = msg.sender;
        }

        function changeSchoolName (string memory _newName) public {
           require(msg.sender == owner, "You are not the owner!");
           schoolName = _newName;
        }
        
        function changedSchoolName(string memory _newName) public {
            require (msg.sender == owner, "You are not the owner!");
            schoolName = _newName;
            emit SchoolNameChanged(_newName, msg.sender);
        }

        uint256 public totalReceived;

        function deposit() public payable{
            totalReceived += msg.value;
             balances [msg.sender] += msg.value;
        }

        mapping (address => uint256)public balances;

        function getBalance(address _person) public view returns (uint256) {
            return balances[_person];
        }
    }