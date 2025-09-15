# KipuBank

A simple Ethereum smart contract written in Solidity that allows users to deposit and withdraw ETH with security constraints.

## Features

- Users can deposit ETH into a personal vault.
- Users can withdraw ETH, limited by a fixed withdrawal cap per transaction.
- Global deposit cap (`bankCap`) ensures the bank cannot exceed a maximum total deposit.
- Emits events for every successful deposit and withdrawal.
- Tracks the number of deposits and withdrawals.
- Implements security best practices:
  - Custom errors
  - Checks-Effects-Interactions pattern
  - Private internal transfer function


## How to Run on Remix

1. Open [Remix IDE](https://remix.ethereum.org).
2. In the file explorer, create a new workspace (or use "default_workspace").
3. Upload the `contracts/KipuBank.sol` file into the `contracts/` folder.
4. In the **Solidity Compiler** tab:
   - Select version `0.8.20`.
   - Click **Compile KipuBank.sol**.
5. In the **Deploy & Run Transactions** tab:
   - Select **Injected Provider - MetaMask** to connect to a testnet (e.g. Sepolia, Goerli).
   - In the constructor fields:
     - Enter the withdrawal limit (e.g. `1000000000000000000` = 1 ETH).
     - Enter the bank cap (e.g. `10000000000000000000` = 10 ETH).
   - Click **Deploy**.
6. Once deployed:
   - Use `deposit()` (make sure to send ETH in the "Value" field).
   - Use `withdraw(amount)` to withdraw ETH (cannot exceed the set withdrawal limit or your balance).
   - Use `getMyBalance()` to check your vault balance.
7. Verify the contract on the testnet explorer if required (via Remix plugin or manually).


