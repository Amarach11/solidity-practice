// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;
contract Practice{
    uint256 _myNumber;

    function store(uint256 _number) public {
        _myNumber = _number;
    }

    function retrieve () public view returns (uint256){
        return _myNumber;
    }

    function add(uint256 _a, uint256 _b, uint256 _c) public pure returns (uint256){
        return _a + _b + _c;
    }

    struct School{
     string Schoolname;
     uint256 Schoolyear;
     bool hard;
    }
    School [] public listofschools;

    function addSchool (string memory _schoolName, uint256 _schoolYear, bool _hard) public{
        listofschools.push(School(_schoolName, _schoolYear, _hard));
    }

    constructor(){
        
    }
}
