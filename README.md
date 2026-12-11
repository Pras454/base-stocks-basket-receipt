# Basket Receipt Agent

Base Stocks Maxxing Builder Quest entry — **Programmable Stock Markets** track.
Deadline: 12 Dec 2026 23:59 UTC = **13 Dec 2026 06:59 WIB**.
Official: https://www.base.org/stocksmaxxing · Rules: https://www.base.org/stocksmaxxing/rules

## Idea
Agents that touch portfolios must be auditable. This agent plans a tokenized-stock
basket rebalance on Base and binds the plan into a SHA-256 **receipt** — target
weights, prices, market status, timestamp, Base Sepolia block height — that anyone
can re-verify before any signature is ever requested.

## Guardrails (by design)
- **Read-only.** No trading, no custody, no wallet connection, no funds.
- **US users refused** for trading plans (quest rule: projects enabling trading for
  US users are ineligible).
- **Market-hours guard.** NYSE-hours model (09:30–16:00 ET, Mon–Fri; holidays not
  modelled and the receipt says so). Closed market ⇒ plan is queued, marked
  non-executable, stale-price warning shown.
- **Weights must sum to 100%** or the agent refuses.

## Base integration
- Live Base Sepolia block height read via public RPC (`https://sepolia.base.org`),
  embedded in every receipt; unreachable RPC is stated in the receipt, not hidden.
- `BasketReceiptRegistry.sol` anchors receipt hashes on Base (testnet-ready,
  stores no funds, executes no trades). Not yet deployed — no gas spent; deploy is
  a one-transaction step on Base Sepolia.

## Run
Open `index.html`. Demo prices are editable placeholders, labelled as such in the UI;
they are not live quotes and this is not financial advice.

## Honest limits
- No live tokenized-stock price feed wired yet (demo prices).
- No on-chain traction yet — built in the final day of the quest.
- Next: Tokenized Stocks API prices, receipt anchoring from the UI, drift alerts.
