//SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract Simple{
    struct Student {
        uint256 number;
        string course;
        bool hard;
    }

    Student[] public allstudents;
    Student public zenkai = Student (400, "BlockChain", true);

    function addStudent(string memory _course, uint256 _number, bool _hard) public{
        allstudents.push(Student(_number, _course, _hard));
    }

    function add(uint256 _a, uint256 _b, uint256 _c) public pure returns (uint256){
        return _a + _b - _c;
    }  


}
