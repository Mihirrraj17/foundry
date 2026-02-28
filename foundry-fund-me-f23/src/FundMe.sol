//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {AggregatorV3Interface} from "@chainlink/contracts/src/v0.8/shared/interfaces/AggregatorV3Interface.sol";
import {PriceConverter} from "./PriceConverter.sol";

error FundMe__NotOwner();

contract FundMe{
    using PriceConverter for uint;
    address[] s_addressofowner;
    mapping(address =>uint) public s_addressToAmountFunded;//storage variable with s_ prefix
    address public i_owner;
    uint public constant MINIMUM_USD=5e18;
    AggregatorV3Interface private s_pricefeed;//private for making contract modular(reusable)

    constructor(address pricefeed){
        i_owner=msg.sender;
        s_pricefeed=AggregatorV3Interface(pricefeed);//Treat this address as a contract that implements the AggregatorV3Interface ABI.”
// It does not deploy a new contract; it just creates a reference to an already‑deployed one at that address
    } //to make make contract modular(reusable), we will add a parameter to constructor for address
    function fund() public payable {
        require(msg.value.getConversionRate(s_pricefeed)>=MINIMUM_USD,"You need to spend more ETH!");
        s_addressofowner.push(msg.sender);
        s_addressToAmountFunded[msg.sender] += msg.value;
    }
    function withdraw() public onlyOwner{
       for(uint index=0;index<s_addressofowner.length;index++){
        address funder=s_addressofowner[index];
        s_addressToAmountFunded[funder]=0;
       }
    }
    
    function getVersion() public view returns (uint) {
        // AggregatorV3Interface version = AggregatorV3Interface(
        //     s_pricefeed
        // );
        return s_pricefeed.version();
    }
       modifier onlyOwner() {
        require(msg.sender==i_owner,"Sender is not owner");
        _;// order of this and aboveline matters

        
    }
     function getAddressToAmountFunded(address fundingAddress) external view returns (uint) {
        return s_addressToAmountFunded[fundingAddress];
     }
     function getFunder(uint index) external view returns (address) {
        return s_addressofowner[index];
     }
}