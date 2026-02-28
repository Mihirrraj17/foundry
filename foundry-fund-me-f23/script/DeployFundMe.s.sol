//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";
 
contract DeployFundMe is Script{
    function run() external returns (FundMe){
        //before startbroadcast->not real transaction
            HelperConfig helperConfig=new HelperConfig();


            address ethUsdPriceFeed=helperConfig.activeNetworkConfig();


        //after startbroadcast-> real transaction
        vm.startBroadcast();//Tells Foundry: “From now on, every external call (like deploying a contract) should be recorded as a transaction that can be sent on‑chain.”
        FundMe fundme=new FundMe(0x694AA1769357215DE4FAC081bf1f309aDC325306);//i have change the address which is now deployed to  mainner
        vm.stopBroadcast();
        return fundme;
    }
   
    }
