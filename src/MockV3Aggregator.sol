// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @notice THIS IS A MOCK CONTRACT FOR TESTING PURPOSES ONLY
 */

contract MockV3Aggregator {
    uint8 public decimals;
    int256 public latestAnswer;
    uint256 public version = 4;

    constructor(uint8 _decimals, int256 _initialAnswer) {
        decimals = _decimals;
        latestAnswer = _initialAnswer;
    }

    function updateAnswer(int256 _answer) public {
        latestAnswer = _answer;
    }

    function latestRoundData()
        public
        view
        returns (
            uint80 roundId,
            int256 answer,
            uint256 startedAt,
            uint256 updatedAt,
            uint80 answeredInRound
        )
    {
        return (0, latestAnswer, 0, block.timestamp, 0);
    }
}
