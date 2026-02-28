//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";

//for now when compiled it will show error as foundry needs to download the chainlink package
//go to toml and mappthis address to local address
library PriceConverter {
    function getprice(AggregatorV3Interface pricefeed) internal view returns (uint) {
       
        (, int256 answer, , , ) = pricefeed.latestRoundData();
        return uint256(answer * 1e10);
    }

    function getConversionRate(uint ethAmount,AggregatorV3Interface pricefeed) internal view returns (uint) {
        uint ethValue = getprice(pricefeed);
        uint ethAmountinUsd = (ethAmount * ethValue) /  1e18;
        return ethAmountinUsd;
    }

}
