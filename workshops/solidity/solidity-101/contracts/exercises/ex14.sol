// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "../exerciseTemplate.sol";
import "./IEx14Solution.sol";

contract Ex14 is ExerciseTemplate {

    constructor(ERC20TD _TDERC20)
        ExerciseTemplate(_TDERC20)
    {}

    function askForPoints() public {
        // Check that the student starts with zero points
        uint256 initialBalance = TDERC20.balanceOf(msg.sender);

        require(
            initialBalance == 0,
            "Solution should start with 0 points"
        );

        // Call the student's solution
        IEx14Solution callerSolution =
            IEx14Solution(msg.sender);

        callerSolution.completeWorkshop();

        // Check that at least 2 points were earned
        uint256 finalBalance = TDERC20.balanceOf(msg.sender);
        uint256 decimals = TDERC20.decimals();

        require(
            finalBalance >= 2 * (10 ** decimals),
            "Solution should end with at least 2 points"
        );

        // Validate Exercise 14 and credit points
        creditStudent(2, msg.sender);
        validateExercise(msg.sender);
    }
}
