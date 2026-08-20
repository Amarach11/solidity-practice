// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract DataTypePractice{
    uint256 public age = 21;
    int256 public temperatureChange = -8;
    bool public classHard = false;
    address payable public receiver;
    address public owner;
    bytes32 public hashNumber;
    string public name = "Happiness";

    constructor() {
        owner = msg.sender;
    }

    function testConversion() public pure returns (uint8) {
        uint256 bigNumber = 300;
        uint8 smallNumber = uint8(bigNumber);
        return smallNumber;
    }

    mapping (address => uint256) public balances; 

    function setBalances (address user, uint256 amount) public {
        balances[user] = amount;
    }

    function getBalances (address user) public view returns(uint256){
        return balances [user];
    }

    struct Students{
       string _name;
        uint256 _age;
        bool _isEnrolled;
    }

    mapping (address => Students) public students;

    function registerStudents (string memory _name, uint256 _age) public {
        students [msg.sender] = Students(_name, _age, true);
    }

    function getStudentage (address _Students) public view returns (uint256){
        return students[_Students]._age;
    }


    
}