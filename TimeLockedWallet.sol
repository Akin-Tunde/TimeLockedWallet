// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract TimeLockedWallet {
    address public owner;
    uint256 public unlockTime;

    constructor(uint256 _unlockTime) {
        require(_unlockTime > block.timestamp, "Unlock time must be in future");
        owner = msg.sender;
        unlockTime = _unlockTime;
    }

    receive() external payable {}

    function withdraw() external {
        require(msg.sender == owner, "Only owner");
        require(block.timestamp >= unlockTime, "Too early");
        payable(owner).transfer(address(this).balance);
    }

    function getBalance() external view returns (uint256) {
        return address(this).balance;
    }
}
