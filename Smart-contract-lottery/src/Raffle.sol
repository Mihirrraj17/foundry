//SPDX-License-Identifier:MIT
pragma solidity ^0.8.18;

import {AutomationCompatibleInterface} from 'chainlink-brownie-contracts/contracts/src/v0.8/automation/AutomationCompatible.sol';
import {VRFCoordinatorV2Interface} from 'chainlink-brownie-contracts/contracts/src/v0.8/vrf/interfaces/VRFCoordinatorV2Interface.sol';

contract Raffle is AutomationCompatibleInterface{
  uint private immutable i_entranceFee;
  uint private immutable i_interval;
  uint private s_lastTimeStamp;
  address payable [] s_players;
  RaffleState s_RaffleState;
  bytes32 private immutable i_keyHash;
  uint64 private immutable i_subId;
  uint16 private minimumRequestConfirmations=3;
  uint32 private i_callbackGasLimit;
  uint32 private numWords=1;
  VRFCoordinatorV2Interface private immutable i_vrfCoordinator;

  error Raffle_NotEnoughEth();
  error Raffle_RaffleNotOpen();

  enum RaffleState{
    OPEN,
    CALCULATING
  }

  constructor(uint entranceFee,
    uint interval,
    address vrfCoordinator,
    bytes32 keyHash,
    uint64 subId,
    uint32 callbackGasLimit){
    i_entranceFee=entranceFee;
    i_interval=interval;
    s_lastTimeStamp=block.timestamp;
    s_RaffleState=RaffleState.OPEN;
    i_vrfCoordinator=VRFCoordinatorV2Interface(vrfCoordinator);
    i_keyHash=keyHash;
    i_subId=subId;
    i_callbackGasLimit=callbackGasLimit;    
  }

  function enterRaffle() external payable {
    if(msg.value<i_entranceFee){
      revert Raffle_NotEnoughEth();
    }
    if(s_RaffleState!=RaffleState.OPEN){
        revert Raffle_RaffleNotOpen();
    }
    s_players.push(payable(msg.sender));
  } 
  function checkUpkeep(bytes memory /* checkData */) public override view returns(bool upkeepNeeded , bytes memory){
    bool isOpen=s_RaffleState==RaffleState.OPEN;
    bool timepassed=(block.timestamp-s_lastTimeStamp)>i_interval;
    bool hasPlayers=s_players.length>0;
    bool hasBalance=address(this).balance>0;

    upkeepNeeded=(isOpen && timepassed && hasPlayers && hasBalance);
    return (upkeepNeeded,'0x0');

  }

  function performUpkeep(bytes calldata /* performData */ ) external override {
    (bool upkeepNeeded, )=checkUpkeep("");
    if(!upkeepNeeded){
      revert();
    }
    s_RaffleState=RaffleState.OPEN;
     uint256 requestId=i_vrfCoordinator.requestRandomWords(i_keyHash,
    i_subId,
    minimumRequestConfirmations,
    i_callbackGasLimit,
    numWords);
  }

  function pickWinner() external returns(address){
    if(block.timestamp-s_lastTimeStamp>i_interval){
    }
    if(address(this).balance>0 && s_players.length>0){}
      s_RaffleState=RaffleState.CALCULATING;

    uint winnerindex=(address(this).balance%s_players.length)  ;
    return s_players[winnerindex];

  }

  //getter
  function getPlayer(uint index) external view returns(address){
    return s_players[index];
  }
  function getRaffleState() external view returns(RaffleState){
    return s_RaffleState;
  }
}


//  i_keyHash,
//     i_subId,
//     s_minimumRequestConfirmations,
//     s_callbackGasLimit,
//     s_numWords