// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Simple counter that anyone can increment or decrement
contract SimpleCounter {
    uint256 public count;
    address public lastUser;
    
    event CountChanged(address indexed user, uint256 newCount, string action);
    
    // Increase counter by 1
    function increment() external {
        count += 1;
        lastUser = msg.sender;
        emit CountChanged(msg.sender, count, "increment");
    }
    
    // Decrease counter by 1
    function decrement() external {
        require(count > 0, "Count is already zero");
        count -= 1;
        lastUser = msg.sender;
        emit CountChanged(msg.sender, count, "decrement");
    }
    
    // Reset counter to zero
    function reset() external {
        count = 0;
        lastUser = msg.sender;
        emit CountChanged(msg.sender, count, "reset");
    }
    
    // Get current count
    function getCount() external view returns (uint256) {
        return count;
    }
}
