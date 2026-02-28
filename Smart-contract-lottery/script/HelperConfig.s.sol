//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {Script} from 'forge-std/Script.sol';
import {VRFCoordinatorV2Interface} from "chainlink-brownie-contracts/contracts/src/v0.8/vrf/interfaces/VRFCoordinatorV2Interface.sol";
import {VRFCoordinatorV2Mock} from 'chainlink-brownie-contracts/contracts/src/v0.8/vrf/mocks/VRFCoordinatorV2Mock.sol';
contract HelperConfig is Script{
NetworkConfig public activeNetworkConfig;    

struct NetworkConfig {
    uint entranceFee;
    uint interval;
    address vrfCoordinator;
    bytes32 keyHash;
    uint64 subId;
    uint32 callbackGasLimit;
}
 constructor(){
    if(block.chainid==11155111){
        activeNetworkConfig= getSepoliaEth();
    }else{
        activeNetworkConfig= getOrCreateAnvil();
    }
 }

function getSepoliaEth() internal returns(NetworkConfig memory){
return NetworkConfig(
    0.01 ether,
    120,
    0x9DdfaCa8183c41ad55329BdeeD9F6A8d53168B1B,
    0x787d74caea10b2b357790d5b5247c2f63d1d91572a9846f780606e4d953677ae,
    0,
    500000
);

    
}

function getOrCreateAnvil() internal returns(NetworkConfig memory){
    uint96 _baseFee=0.01 ether ;
    uint96 _gasPriceLink;
    vm.startBroadcast();
    VRFCoordinatorV2Mock vrfCoordinatorV2Mock= new VRFCoordinatorV2Mock(_baseFee,_gasPriceLink);
    vm.stopBroadcast();
    
    return NetworkConfig({
            entranceFee:0.01 ether,
            interval:30,//500 in web
            vrfCoordinator:address(vrfCoordinatorV2Mock),
            keyHash:0x787d74caea10b2b357790d5b5247c2f63d1d91572a9846f780606e4d953677ae,
            subId:0, 
            callbackGasLimit:500000//500,000 gas limit)
         
      

    });
}

}