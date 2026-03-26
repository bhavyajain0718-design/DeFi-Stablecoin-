//SPDX-License-Identifier : MIT

// This is considered an Exogenous, Decentralized, Anchored (pegged), Crypto Collateralized low volitility coin

// Layout of Contract:
// version
// imports
// interfaces, libraries, contracts
// errors
// Type declarations
// State variables
// Events
// Modifiers
// Functions

// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// view & pure functions


pragma solidity ^0.8.30;

import {ERC20Burnable, ERC20} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/** 
 * @title Decentralized Stable Coin
 * @author Bhavya Jain
 * Collateral : Exogenous (BTC or ETH)
 * Minting : Algorithmic
 * Relative Stability : Pegged to USD
 *
 * This is the contract meant to be governed by DSCEngine . This contract is just the ERC20 
    implementation of stablecoin system.
 */

contract DecentralizedStableCoin is ERC20Burnable,Ownable{

    error DecentralizedStableCoin__MustBeMoreThan0();
    error DecentralizedStableCoin__InsufficientBalance();
    error DecentralizedStableCoin__ZeroAddress();

    constructor() ERC20("DecentralizedStableCoin","DSC") Ownable(msg.sender) {

    }

    function burn(uint256 _amount) public override onlyOwner{
        uint256 balance = balanceOf(msg.sender);
        if(_amount <= 0){
            revert DecentralizedStableCoin__MustBeMoreThan0();
        }
        if (balance <= _amount){
            revert DecentralizedStableCoin__InsufficientBalance();
        }
        super.burn(_amount); //super -> use the burn function from the parent class
    }

    function mint(address _to, uint256 _amount) external onlyOwner returns(bool){
        if(_to == address(0)){
            revert DecentralizedStableCoin__ZeroAddress();
        }
        if(_amount <= 0){
            revert DecentralizedStableCoin__InsufficientBalance();
        }
        _mint(_to,_amount);
        return true ;
    }

}