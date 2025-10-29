// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @title Checklist - A simple immutable daily checklist for productivity
/// @author 
/// @notice This contract lets each user maintain their own on-chain daily checklist

contract Checklist {
    struct Task {
        string description;
        bool completed;
        uint256 timestamp;
    }

    // Each user's checklist is private to them
    mapping(address => Task[]) private userTasks;

    /// @notice Add a new task to your checklist
    /// @param _description The description of the task
    function addTask(string calldata _description) external {
        userTasks[msg.sender].push(
            Task({
                description: _description,
                completed: false,
                timestamp: block.timestamp
            })
        );
    }

    /// @notice Mark one of your tasks as completed
    /// @param _taskIndex The index of the task in your checklist
    function completeTask(uint256 _taskIndex) external {
        require(_taskIndex < userTasks[msg.sender].length, "Invalid task index");
        require(!userTasks[msg.sender][_taskIndex].completed, "Already completed");
        userTasks[msg.sender][_taskIndex].completed = true;
    }

    /// @notice Get all tasks in your checklist
    /// @return An array of your tasks
    function getMyTasks() external view returns (Task[] memory) {
        return userTasks[msg.sender];
    }

    /// @notice Get the total number of your tasks
    function getTaskCount() external view returns (uint256) {
        return userTasks[msg.sender].length;
    }
}
