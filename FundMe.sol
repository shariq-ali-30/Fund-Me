// SPDX-License-Identifier: MIT
pragma solidity 0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts@1.5.0/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

contract FundMe {
    uint public minimumUSD = 5e18;

    function fund() public payable {
        require(
            getConversionPrice(msg.value) >= minimumUSD,
            "Didn't send enough ETH"
        );
    }

    function withdraw() public {}

    function getEthPrice() public view returns (uint) {
        AggregatorV3Interface priceFeed = AggregatorV3Interface(
            0x694AA1769357215DE4FAC081bf1f309aDC325306
        );
        (, int256 price, , , ) = priceFeed.latestRoundData();
        return uint(price * 1e10);
    }

    function getConversionPrice(uint ethAmount) public view returns (uint) {
        uint ethPrice = getEthPrice();
        uint ethAmountInUsd = (ethPrice * ethAmount) / 1e18;
        return ethAmountInUsd;
    }
}
