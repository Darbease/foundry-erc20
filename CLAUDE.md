# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Foundry-based Solidity project for ERC20 token development (Cyfrin Updraft course). Uses Solidity ^0.8.13 with forge-std as the sole dependency (via git submodule).

## Commands

- **Build:** `forge build`
- **Test all:** `forge test`
- **Test verbose:** `forge test -vvv`
- **Test single function:** `forge test --mt test_FunctionName`
- **Test single contract:** `forge test --mc ContractName`
- **Fuzz test with runs:** `forge test --mt testFuzz_FunctionName --fuzz-runs 1000`
- **Format code:** `forge fmt`
- **Check formatting:** `forge fmt --check`
- **Gas snapshot:** `forge snapshot`
- **Deploy script:** `forge script script/Counter.s.sol:CounterScript --rpc-url <rpc_url> --private-key <key>`

## Project Structure

- `src/` — Solidity source contracts
- `test/` — Test files (convention: `*.t.sol`), inherit from `forge-std/Test.sol`
- `script/` — Deployment scripts (convention: `*.s.sol`), inherit from `forge-std/Script.sol`
- `lib/forge-std` — forge-std submodule dependency

## Conventions

- License: `SPDX-License-Identifier: UNLICENSED`
- Test function naming: `test_` prefix for unit tests, `testFuzz_` prefix for fuzz tests
- Each test contract has a `setUp()` function for test fixture initialization
- Deployment scripts use `vm.startBroadcast()` / `vm.stopBroadcast()` pattern
- CI runs `forge fmt --check`, `forge build --sizes`, and `forge test -vvv`

## General Instructions

1. Be brief and direct. Minimise output tokens.
2. If you don't know the answer, say so explicitly. Do not make things up EVER.
3. If unsure about proposed changes, discuss them BEFORE making changes to files.
4. This is a learning project - be ready to explain concepts, walk through code behavior, and help debug issues.
5. When asked about Foundry or Solidity concepts, provide clear explanations with context.
6. When you make a code change to fix an error explain why it was necessary. 
