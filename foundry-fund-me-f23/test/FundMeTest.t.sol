// //SPDX-License_Identifier:MIT
// pragma solidity ^0.8.18;

// import {Test,console} from "forge-std/Test.sol";
// import {FundMe} from "../src/FundMe.sol";
// import {PriceConverter} from "../src/PriceConverter.sol";
// //.. means one direcotry back, cant directly name here as it is not forge-std
// contract FundMETEst is Test{
//     // uint number=1;
//     //      number=2;
//     FundMe fundMe;
    
//      function setUp() external{
//         //us->FundMeTest->FundMe
//      fundMe=new FundMe();
//      }
//     function testMinimumDollarIsFive() public {
//         assertEq(fundMe.MINIMUM_USD(),5e18);
//     }
//     function testOwnerIsMsgSender() public {
//         assertEq(fundMe.i_owner(),address(this));
//     }    

//     //    console.log(number);
//     //    console.log("Hello ");
//     //    assertEq(number,2);
//      function testPriceFeedVersionIsAccurate() public{
    
//         uint256 version=fundMe.getVersion();
//         assert(version==3); //it will show as address mentioned is in eth sepolia network

//         // What can we do to work with addresses outside our system?

// // 1. Unit
// //    - Testing a specific part of our code

// // 2. Integration
// //    - Testing how our code works with other parts of our code

// // 3. Forked
// //    - Testing our code on a simulated real environment

// // 4. Staging
// //    - Testing our code in a real environment that is not prod

//     }
//     //forge test -m functionname   allows to run specific test functions
    
// }
// //forge test allows you to run files in test section 
// //forge script allows you to run file in the script section
// //console.log allows to print
// //forge test -vv alllows to print log
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {Test} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";
import {DeployFundMe} from "../script/DeployFundMe.s.sol";
 
contract FundMeTest is Test {
    FundMe fundMe;
    address USER=makeAddr('user');
    uint constant SEND_VALUE=0.1 ether;
    uint constant STARTING_BALANCE=10 ether;

    function setUp() external {
        DeployFundMe deployerfundme = new DeployFundMe();
        fundMe = deployerfundme.run();//this is done to avoid redeploying contract addr again
        // vm.deal(USER,STARTING_BALANCE);// need to use deal as there is no balance prior so it will show error
        //fundMe = new FundMe();
    }

    function testPriceFeedVersionIsAccurate() public view{
        uint256 version = fundMe.getVersion();
        assertEq(version,4);
    }
    function testMinimumDollarIsFive() public {
         assertEq(fundMe.MINIMUM_USD(),5e18);
   }
     function testOwnerIsMsgSender() public {
        //  assertEq(fundMe.i_owner(),address(this));
         assertEq(fundMe.i_owner(),msg.sender);//again msg.sender becomes the deployer
    }    
    // function testFundFailsWithoutEnoughETH() public {
    //     vm.expectRevert();//hey! the next line should revert
    //     fundMe.fund{value: 0}();//fails when this command fails
    // }

    // function testFundUpdatesFundedDataStructure() public {
    //     vm.prank(USER);//the next TX will be sent byUSER
    //     fundMe.fund{value:SEND_VALUE}();
    //     // uint256 amountFunded = fundMe.getAddressToAmountFunded(address(this));
    //     uint amountFunded = fundMe.getAddressToAmountFunded(USER);
    //     assertEq(amountFunded, SEND_VALUE);
    } 
