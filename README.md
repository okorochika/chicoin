# chicoin

A simple Stacks fungible token project powered by [Clarinet](https://docs.hiro.so/clarinet).

This repository contains a basic fungible token smart contract called `chicoin`, along with a Clarinet project for local development, testing, and analysis.

## Project structure

- `LICENSE` – Project license.
- `README.md` – This documentation.
- `clarinet/` – Clarinet project root
  - `Clarinet.toml` – Clarinet configuration
  - `contracts/chicoin.clar` – Main chicoin fungible token contract
  - `tests/chicoin.test.ts` – Test scaffold for the contract
  - `settings/` – Network configuration files

## Prerequisites

- [Clarinet](https://docs.hiro.so/clarinet) **3.x** installed and available on your `PATH`.

You can verify your installation with:

```bash path=null start=null
clarinet --version
```

## Getting started

From the project root:

```bash path=null start=null
cd clarinet
```

Install JavaScript dependencies (optional, for running tests):

```bash path=null start=null
npm install
```

## chicoin smart contract

The `chicoin` contract is a simple fungible token implemented in Clarity.

Key features:

- Defines a fungible token named `chicoin` using `define-fungible-token`.
- Stores the deployer as the contract owner in `contract-owner`.
- Allows only the owner to mint new tokens with `mint`.
- Provides a `transfer` function for moving tokens between principals.
- Exposes read-only functions for querying balances and total supply.

### Main entry points

All functions below live in `clarinet/contracts/chicoin.clar`.

- `get-owner` (read-only)
  - Returns the principal stored as the contract owner.
- `get-balance (owner principal)` (read-only)
  - Returns the `chicoin` token balance for `owner`.
- `get-total-supply` (read-only)
  - Returns the total supply of `chicoin`.
- `mint (amount uint) (recipient principal)` (public)
  - Mints `amount` tokens to `recipient`.
  - Only callable by the contract owner.
  - Errors:
    - `err u100` – unauthorized caller.
    - `err u101` – `amount` is zero.
- `transfer (amount uint) (sender principal) (recipient principal)` (public)
  - Transfers `amount` tokens from `sender` to `recipient`.
  - Errors:
    - `err u101` – `amount` is zero.

## Running checks

From the `clarinet/` directory, run Clarinet’s static analysis and compilation checks:

```bash path=null start=null
cd clarinet
clarinet check
```

This will validate the syntax and semantics of the `chicoin` contract.

## Running tests

To run the generated TypeScript tests (after `npm install` inside `clarinet/`):

```bash path=null start=null
cd clarinet
npm test
```

## Notes

- The contract uses `clarity_version = 4` and `epoch = 'latest'` as configured in `Clarinet.toml`.
- You can extend the `chicoin` contract with additional functionality such as token metadata or access control as your project evolves.
