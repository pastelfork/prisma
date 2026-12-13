// SPDX-License-Identifier: MIT
pragma solidity ^0.8.10;

//import "./aave-v3-core/contracts/flashloan/base/FlashLoanSimpleReceiverBase.sol";
//import "./aave-v3-core/contracts/interfaces/IPoolAddressesProvider.sol";
import "./aave-v3-core/contracts/dependencies/openzeppelin/contracts/IERC20.sol";
//import { ITroveManager } from "./interfaces/ITroveManager.sol";
import "./aave-v3-core/contracts/interfaces/IPool.sol";

contract SimpleFlashLoan {
    address payable owner;
    address private rethTroveManagerAddress = 0x0d6741f1A3A538F78009ca2e3a13F9cB1478B2d0;
    address private IPoolAddress = 0x87870Bca3F3fD6335C3F4ce8392D69350B4fA4E2;

    //ITroveManager private troveContract;
    IPool private poolContract;
    
    constructor()
        //FlashLoanSimpleReceiverBase(IPoolAddressesProvider(_addressProvider))
    {
        owner = payable(msg.sender);

        //troveContract = ITroveManager(rethTroveManagerAddress);
        poolContract = IPool(IPoolAddress);
    }

    function fn_RequestFlashLoan(address _token, uint256 _amount) public {
        address receiverAddress = address(this);
        address asset = _token;
        uint256 amount = _amount;
        bytes memory params = "";
        uint16 referralCode = 0;

        poolContract.flashLoanSimple(
            receiverAddress,
            asset,
            amount,
            params,
            referralCode
        );
    }
    
        //This function is called after your contract has received the flash loaned amount

    function  executeOperation(
        address asset,
        uint256 amount,
        uint256 premium,
        address initiator,
        bytes calldata params
    )  external returns (bool) {
        
        //Logic goes here
        
        //(bool success, ) = rethTroveManagerAddress.call(params);
        //require(success, "Call to rethTroveManager Failed");

        uint256 totalAmount = amount + premium;
        IERC20(asset).approve(address(poolContract), totalAmount);

        return true;
    }

    receive() external payable {}
}
