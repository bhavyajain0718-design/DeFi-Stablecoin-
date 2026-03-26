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

import {DecentralizedStableCoin} from "./DecentralizedStableCoin.sol";

/** 
 * @title DSCEngine
 * @author Bhavya Jain
 * 
 * The system is designed to be as minimal as possible and to maintain 1token = 1dollar peg.
 * This stablecoin has the properties:
 *  -Exogenous collateral
 *  -Algorithmically stable
 *  -Anchored Dollar
 *
 * Our DSC system should always be over collateralized, at no point should the value
 * of all collateral should be less than or equal to the value of Dollar backed DSC
 *
 * It is similar to DAI if it had no governance, no fee, and was only backed by WETH & WBTC.
 * 
 * @notice This contract is the core of DSC System. It handles all the logic for minting and redeeming DSC
           as well as depositing & withdrawing collateral
 * @notice This contract is based on the MakerDAO DSS system
 */
contract DSCEngine {
    /////////////
    ///ERRORS///
    ////////////

    error DSCEngine__AmountShouldBeMoreThanZero();
    error DSCEngine__TokenAddressesAndPriceFeedAddressesLengthShouldBeSame();
    error DSCEngine__TokenNotAllowed();


    /////////////////////
    ///STATE VARIABLES///
    /////////////////////

    mapping(address token => address priceFeed) private s_priceFeeds; 
    DecentralizedStableCoin private immutable i_DSC;

    ////////////////
    ///MODIFIERS////
    ////////////////

    modifier moreThanZero(uint256 _amount){
        if(_amount==0){
            revert DSCEngine__AmountShouldBeMoreThanZero();
        }
        _;
    }

    modifier isAllowedToken(address _token){
        if(s_priceFeeds[token]==address){
            revert DSCEngine__TokenNotAllowed();
        }
        _;
    }

    //////////////////
    ///CONSTRUCTOR//// 
    //////////////////

    constructor(address[]memory tokenAddresses,address[]memory priceFeedAddresses,addres dscAddress){
        if(tokenAddresses.length != priceFeedAddresses.length){
            revert DSCEngine__TokenAddressesAndPriceFeedAddressesLengthShouldBeSame();
        }
        for(uint256 i=0;i<tokenAddresses.length;i++){
            s_priceFeeds[tokenAddresses[i]] = priceFeedAddresses[i];
        }
        i_DSC = DecentralizedStableCoin(dscAddress);
    }

    /////////////////////////
    ///EXTERNAL FUNCTIONS//// 
    ////////////////////////

    function DepositCollateralAndMintDSC()external{}

    function DepositCollateral(address tokenCollateralAddress, uint256 _amountCollateral)external moreThanZero(_amountCollateral) isAllowedToken(tokenCollateralAddress){}

    function RedeemCollateralForDSC()external{}  

    function RedeemCollateral()external{}

    function MintDSC()external{}

    function BurnDSC(){ // if people had less value collateral and doesnt wanted to get liquidated --> they could simply burn their DSC token
    }

    function Liquidate()external{// other users can call to remove peoples position to save the protocol
    }

    function GetHeathFactor() external view{// let people liquidate others position if undercollaterlized with an incentive 
    }
}