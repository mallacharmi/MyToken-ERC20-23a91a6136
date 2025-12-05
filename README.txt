# MyToken (MTK)

## Overview
MyToken is a simple ERC-20 compliant token built on the Ethereum blockchain for learning purposes.  
It demonstrates how ERC-20 tokens work under the hood, including transfers, approvals, allowances, and events.

This project was built using Solidity and deployed/tested in Remix IDE.

---

## Token Details
- **Name:** MyToken  
- **Symbol:** MTK  
- **Decimals:** 18  
- **Total Supply:** 1,000,000 MTK (represented as `1000000000000000000000000` in smallest units)

---

## Features
- ✔️ Standard ERC-20 implementation  
- ✔️ Token metadata (name, symbol, decimals)  
- ✔️ Balance tracking  
- ✔️ Transfer tokens between addresses  
- ✔️ Approve third-party accounts to spend tokens  
- ✔️ transferFrom to allow delegated transfers  
- ✔️ Emits **Transfer** and **Approval** events  
- ✔️ Input validation (checks zero address, balance, allowance)  

---

## Smart Contract Used
File: **MyToken.sol**  
Language: **Solidity ^0.8.0**

Key implemented functions:
- `balanceOf(address)`  
- `transfer(address, uint256)`  
- `approve(address, uint256)`  
- `allowance(address, address)`  
- `transferFrom(address, address, uint256)`  
- `getTokenInfo()` and `getTotalSupply()` helper functions  

---

## How to Deploy (Using Remix IDE)

1. Open **https://remix.ethereum.org/**
2. Create a new file named **MyToken.sol**
3. Paste the ERC-20 contract code
4. Go to **Solidity Compiler**
   - Select version **0.8.x**
   - Click **Compile MyToken.sol**
5. Go to **Deploy & Run Transactions**
   - Environment: **Remix VM (Prague)**  
   - Account: Use **Account[0]**  
   - Enter constructor parameter:  
     ```
     1000000000000000000000000
     ```
     (1,000,000 tokens with 18 decimals)
   - Click **Deploy**

---

## How to Use

### 🔹 Check Balance
```solidity
balanceOf(address)
