//1.Deploy mocks when we are on a local anvil chain
//2.Keep track of contract across different chains
//Sepolia ETH/USD
//Mainnet ETH/USD

//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {Script} from "forge-std/Script.sol";
   // import {MockV3Aggregator} from "../test/Mock.sol";

contract HelperConfig is Script{
    NetworkConfig public activeNetworkConfig;
    // uint8 _decimals=8;
    // int256 _INITIAL_PRICE=2000e8;
    //if we are on a local anvil chain, deploy mocks
    // otherwise, get the price feed address from the respective chain
     struct NetworkConfig {
        address priceFeed;
     }
      constructor() {
        if (block.chainid == 11155111) {
            activeNetworkConfig = getSepoliaEthConfig();
        //  } else if (block.chainid==1) {
        //    activeNetworkConfig = getMainnetEthConfig();
        // } else {
        //     activeNetworkConfig = getorCreateAnvilEthConfig();
        // }
     }}
    function getSepoliaEthConfig() public pure returns (NetworkConfig memory) {
        NetworkConfig memory sepoliaConfig = NetworkConfig({
            priceFeed: 0x694AA1769357215DE4FAC081bf1f309aDC325306
        });
        return sepoliaConfig;
    }
        //Sepolia ETH/USD Price Feed Address
        //vrf address
        //gas price
    //     function getMainnetEthConfig() public pure returns (NetworkConfig memory) {
    //     NetworkConfig memory mainnetConfig = NetworkConfig(0x5f4eC3Df9cbd43714FE2740f5E3616155c5b8419);
    //     return mainnetConfig;
    // }
    // function getorCreateAnvilEthConfig() public returns(NetworkConfig memory) {//cant do view or oure
    //     //deploy the mocks
    //     //Return the mock address
    //     if (activeNetworkConfig.priceFeed != address(0)) {
    //         return activeNetworkConfig;
    //     }
    //     vm.startBroadcast();
    //     MockV3Aggregator mockPriceFeed = new MockV3Aggregator(_decimals, _INITIAL_PRICE);
    //     vm.stopBroadcast();
    //     NetworkConfig memory anvilConfig = NetworkConfig({
    //         priceFeed: address(mockPriceFeed)
    //     });
    //     return anvilConfig;
        
    // }   // price feed address
    //    function getorCreateAnvilEthConfig() public returns (NetworkConfig memory) {
    // if (activeNetworkConfig.priceFeed != address(0)) {
    //     return activeNetworkConfig;
    // }

    // vm.startBroadcast();
    // MockV3Aggregator mockPriceFeed = new MockV3Aggregator(_decimals, _INITIAL_PRICE);
    // vm.stopBroadcast();

    // NetworkConfig memory anvilConfig = NetworkConfig({
    //     priceFeed: address(mockPriceFeed)
    // });

    // activeNetworkConfig = anvilConfig; // <--- add this line
    // return anvilConfig;
}



