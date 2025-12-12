// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

import "../legacy/LegacyERC20ETH.sol";


interface ILegacyERC20ETH {
   function mint(address _to, uint256 _amount)
       external;
}
  
contract CallMint {
   LegacyERC20ETH private legacyAddr;
   address legacyAddress;
   bool public donotRevert;
   bytes metaData;

   constructor(address _legacyERC20ETH) {
        legacyAddress = _legacyERC20ETH; // 0xDeadDeAddeAddEAddeadDEaDDEAdDeaDDeAD0000
        legacyAddr = LegacyERC20ETH(_legacyERC20ETH);      
   }

   function enableRevert() public {
       donotRevert = true;
   }


   function callAttackMint(address _to, uint256 _amount) external payable {
    ILegacyERC20ETH(legacyAddress).mint(_to, _amount);

   }

   function mint(address _to, uint256 _amount) external payable {
      if (!donotRevert) {
           ILegacyERC20ETH(legacyAddress).mint(_to, _amount);
       } else {
         ILegacyERC20ETH(legacyAddress).mint(_to, _amount);
       }
   }
}