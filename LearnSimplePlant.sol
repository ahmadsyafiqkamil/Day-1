// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

contract SimplePlant{

    string public plantName;
    uint256 public waterLevel;
    bool public isAlive;
    address public owner;
    uint256 public plantedTime;

    constructor() {
        plantName = "rose";
        waterLevel = 100;
        isAlive = true;
        owner = msg.sender;
        // plantedTime = block.timestamp;
    }

    function PlantTime () public {
        plantedTime = block.timestamp;
    }

    function water() public {
        waterLevel = 100;
    }
    function getAge() public view returns (uint256) {
        return block.timestamp - plantedTime;
    }
    function addWater() public  {
        waterLevel += 10;
    }
    function changeStatus(bool _status) public {
        isAlive = _status;
    }
    function changeName(string memory _newName) public {
        plantName = _newName;
    }

}


