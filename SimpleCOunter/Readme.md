# SimpleCounter

SimpleCounter is a minimal Solidity contract that provides a public counter anyone can increment, decrement, or reset.

- Contract: [`SimpleCounter`](SimpleCounter.sol)
- Source: [SimpleCounter.sol](SimpleCounter.sol)
- License: MIT
- Solidity: ^0.8.20

## Overview

- Counter state: [`SimpleCounter.count`](SimpleCounter.sol) (public uint256)
- Last caller: [`SimpleCounter.lastUser`](SimpleCounter.sol) (public address)
- Event: [`SimpleCounter.CountChanged`](SimpleCounter.sol) (emitted on updates)

Available external functions:

- [`SimpleCounter.increment`](SimpleCounter.sol) — increase counter by 1
- [`SimpleCounter.decrement`](SimpleCounter.sol) — decrease counter by 1 (reverts if zero)
- [`SimpleCounter.reset`](SimpleCounter.sol) — set counter to zero
- [`SimpleCounter.getCount`](SimpleCounter.sol) — view current count

## Quick usage

- Open [SimpleCounter.sol](SimpleCounter.sol) in Remix or compile with Hardhat/Foundry.
- Deploy the contract and call the functions above to interact.

Example (ethers.js, once deployed):

```js
const tx = await contract.increment();
await tx.wait();
const current = await contract.getCount();
console.log(current.toString());
```
