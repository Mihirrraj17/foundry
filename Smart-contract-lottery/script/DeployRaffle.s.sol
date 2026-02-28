//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {Script} from 'forge-std/Script.sol';
import {Raffle} from '../src/Raffle.sol';
import {HelperConfig} from './HelperConfig.s.sol';

contract DeployRaffle is Script{
    // uint entranceFee;
    // uint interval;
    // address vrfCoordinator;
    // bytes32 keyHash;
    // uint64 subId;
    // uint32 callbackGasLimit;
 function run() external {
  HelperConfig helperConfig= new HelperConfig();
  (uint entranceFee,
  uint interval,
  address vrfCoordinator,
  bytes32 keyHash,
  uint64 subId,
  uint32 callbackGasLimit)=helperConfig.activeNetworkConfig();


  vm.startBroadcast() ;
  Raffle raffle=new Raffle(entranceFee,
     interval,
     vrfCoordinator,
     keyHash,
     subId,
     callbackGasLimit);
  vm.stopBroadcast();
 }
}