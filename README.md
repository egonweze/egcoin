# egcoin

EGCoin is a fungible token implemented as a Clarity smart contract and managed with [Clarinet](https://docs.hiro.so/clarinet).

## Project layout

- `egcoin-contract/` – Clarinet project containing the Clarity contracts and tests
  - `contracts/egcoin.clar` – main EGCoin fungible token contract
  - `contracts/sip-010-ft-trait.clar` – SIP-010 fungible token trait definition
  - `Clarinet.toml` – Clarinet project configuration
  - `tests/` – JavaScript/TypeScript tests for the contract (scaffolded by Clarinet)

## Getting started

### Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet) installed and available on your PATH
- Node.js and npm (for running tests)

### Initialize and inspect the Clarinet project

From the repository root (`egcoin`):

```powershell path=null start=null
cd "C:\Users\NKECHI OKOYE\Documents\GitHub\egcoin"
cd .\egcoin-contract
Get-ChildItem
```

### Run static checks on the contract

```powershell path=null start=null
cd "C:\Users\NKECHI OKOYE\Documents\GitHub\egcoin\egcoin-contract"
clarinet check
```

### Run tests

```powershell path=null start=null
cd "C:\Users\NKECHI OKOYE\Documents\GitHub\egcoin\egcoin-contract"
npm install
npm test
```

## Contract overview

The `egcoin` contract implements a SIP-010–style fungible token with:

- Name: `EG Coin`
- Symbol: `EGC`
- Decimals: `6`
- Capped total supply (configurable via `MAX-SUPPLY` constant)
- Owner-only minting and burning
- Standard balance, total-supply, and transfer functions

The contract is designed so that only the contract owner can mint or burn tokens, while any principal can transfer tokens they own.
