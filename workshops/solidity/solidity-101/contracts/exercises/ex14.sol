
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "./IEx14Solution.sol";

interface IEx01 {
    function ping() external;
}

interface IEx14 {
    function askForPoints() external;
}

contract MyEx14Solution is IEx14Solution {

    IEx01 public constant ex01 =
        IEx01(0x9DC488038175076Ab6A645682A9148D63D5841d4);

    IEx14 public constant ex14 =
        IEx14(0x6Df72d38CC7D5A181aa2A026e89d8D95a8576619);

    function completeWorkshop() external override {
        ex01.ping();
    }

    function claimExercise14() external {
        ex14.askForPoints();
    }
}
