# MyToken (MTK) – ERC-20 Token

## 📌 Overview
MyToken (MTK) is a fully functional ERC-20 compliant cryptocurrency token built on the Ethereum blockchain as part of a learning and hands-on development project.  
The project demonstrates key blockchain concepts such as smart contract development, token management, balance tracking, allowances, delegated transfers, event logging, and secure validation checks.

This token strictly follows the ERC-20 standard and is compatible with wallets, exchanges, and DApps.

---

## 📊 Token Details

| Property      | Value |
|---------------|-------|
| **Name**      | MyToken |
| **Symbol**    | MTK |
| **Decimals**  | 18 |
| **Total Supply** | 1,000,000 MTK (1,000,000 × 10¹⁸ units) |

Constructor total supply value used during deployment:

1000000000000000000000000


---

## 📘 What is ERC-20?

ERC-20 is the most widely used standard for fungible tokens on Ethereum.  
It defines a consistent set of functions and events that every token must implement:

- `totalSupply`
- `balanceOf`
- `transfer`
- `approve`
- `allowance`
- `transferFrom`
- `Transfer` event
- `Approval` event

This ensures smooth interoperability with wallets, smart contracts, decentralized exchanges, and blockchain explorers.

---

## 🧩 Implemented Features

### ✔ Core ERC-20 Functions
- Track token supply (`totalSupply`)
- Track balances of each address (`balanceOf`)
- Transfer tokens (`transfer`)
- Approve a spender (`approve`)
- Check allowed spending (`allowance`)
- Delegated transfer (`transferFrom`)

### ✔ Required Events
- `Transfer(from, to, value)`
- `Approval(owner, spender, value)`

### ✔ Input Validations
- Prevent transfers to the zero address  
- Ensure sender has sufficient balance  
- Validate sufficient allowance for delegated transfers  
- Prevent arithmetic errors (handled by Solidity 0.8.x)

---

# 🚀 Deployment Guide (Remix IDE)

## 1️⃣ Open Remix
Visit:  
https://remix.ethereum.org/

## 2️⃣ Create Solidity File
- Create folder: `contracts/`
- Create file: `MyToken.sol`
- Paste the complete ERC-20 smart contract code

## 3️⃣ Compile
- Open **Solidity Compiler**
- Select version **0.8.x**
- Click **Compile MyToken.sol**
- Ensure the compilation has **zero errors**

## 4️⃣ Deploy
- Open **Deploy & Run Transactions**
- Environment: **Remix VM (Prague/London)**
- Contract: **MyToken**
- Enter total supply value:

1000000000000000000000000

- Click **Deploy**

The contract will appear under **Deployed Contracts**.

---

# 🧪 Usage Examples

### ✔ Check balance

balanceOf(<address>)

### ✔ Transfer 1 MTK

transfer(<address>, 1000000000000000000)

### ✔ Approve spender for 5 MTK

approve(<spender>, 5000000000000000000)


### ✔ Delegated transfer (spending approved tokens)

transferFrom(<owner>, <receiver>, 2000000000000000000)

---

# 🔍 Testing Summary

| Test | Result |
|------|--------|
| Contract compiled successfully | ✅ |
| Contract deployed successfully | ✅ |
| Basic transfer functionality | ✅ |
| Approve functionality | ✅ |
| transferFrom functionality | ✅ |
| Transfer to zero address | ❌ Reverts as expected |
| Transfer more than balance | ❌ Reverts as expected |
| transferFrom exceeding allowance | ❌ Reverts as expected |

Each revert correctly produced the intended validation error messages.

---

# 📸 Required Screenshots

Store screenshots inside:

screenshots/


### Recommended files:
- `compilation.png` – successful compilation  
- `deployment.png` – deployed contract  
- `Balance.png` – initial balance for Account A  
- `token-info.png` – name, symbol, decimals, supply  
- `transfer-test.png` – successful transfer  
- `Balance-check-after-transfer.png` – updated balances  
- `Spending.png` – delegated transfer by Account B  
- `event-Approve.png` – Approval event  
- `event-allowance.png` – Allowance event  
- `Edgecase-test1.png` – transfer to zero address test  
- `Edgecase-test2.png` – transfer greater than balance test  

---

# 📁 Project Structure


### ✔ Actual Screenshot File Names Used

- `compilation.png` – Successful compilation  
- `deployment.png` – Contract deployed  
- `token-info.png` – Name, symbol, decimals, supply  
- `transfer-test.png` – Successful transfer  
- `event-approve.png` – Approval event  
- `event-allowance.png` – Allowance event  
- `event-insufficient allowance.png` – transferFrom exceeding allowance  
- `event-insufficient balance.png` – Transfer exceeding balance  
- `event-cannot transfer to zero address.png` – Zero address transfer failure  

---
my-token/
├── contracts/
│ └── MyToken.sol
├── README.md
├── screenshots/
│ ├── compilation.png
│ ├── deployment.png
│ ├── token-info.png
│ ├── transfer-test.png
│ ├── event-approve.png
│ ├── event-allowance.png
│ ├── event-insufficient allowance.png
│ ├── event-insufficient balance.png
│ ├── event-cannot transfer to zero address.png
└── LEARNING.md


---

# 🎓 Conclusion
This project successfully demonstrates a complete ERC-20 token implementation, proper validation logic, and real blockchain testing.  
It lays a solid foundation for advanced smart contract development including minting, burning, Ownable tokens, OpenZeppelin usage, and real testnet deployments.
