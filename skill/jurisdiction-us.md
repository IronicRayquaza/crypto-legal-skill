# US Jurisdiction Notes

Scope: founders who are US-based, have US team members, or are marketing/selling to US users. This is the jurisdiction with the most enforcement history and the most fact-specific case law — treat everything here as background for a lawyer conversation, not a self-serve answer.

## The central question: does the Howey test catch your token?

The US Supreme Court's *SEC v. Howey* test asks whether something is an "investment contract" (and therefore a security) based on four factors, all of which need to be present:

1. **Investment of money** — did people pay something of value to get the token?
2. **Common enterprise** — are buyers' fortunes tied together / to the promoter's efforts?
3. **Expectation of profit** — did buyers reasonably expect to profit?
4. **Derived from the efforts of others** — specifically from a promoter or third party's managerial/entrepreneurial effort, not the buyer's own work?

This is a *facts-and-circumstances* test applied to the **economic reality** of a transaction, not its label. Calling something a "utility token" in the whitepaper doesn't exempt it if the actual offering and marketing read as an investment. Conversely, a token that genuinely has no profit expectation attached (pure access/utility, no scarcity-driven price narrative, no team/treasury actions framed as driving holder returns) has a different profile.

Things that tend to push toward "investment contract":
- Marketing that talks about price, "moon," ROI, staking yield funded by inflation/new buyer demand, "limited supply" framed as a price driver
- Team commitments to buy back, burn, or otherwise manage token price/supply post-launch
- Pre-sale or VC rounds priced explicitly as token allocations with vesting tied to project milestones
- A roadmap where holder value is presented as flowing from the team's ongoing development work, not from using the token for its stated utility

Things that tend to push toward "not an investment contract" (though no single factor is dispositive):
- Token only usable for an existing, live product/service (genuine utility at time of distribution, not "coming soon")
- No scarcity-as-investment-thesis marketing
- Distribution mechanism (e.g., airdrop to actual users, not a public sale) that doesn't read as a capital-raising event
- Decentralization — if no single party's efforts are what's expected to drive value (genuinely community/protocol-driven), the "efforts of others" prong weakens. This is fact-intensive and courts/SEC have not settled a bright-line "sufficiently decentralized" threshold.

## What actually triggers exposure for most Solana projects

Most Solana founders are not running an exchange or custodian — they're issuing a token and/or building a protocol. For that profile, the live questions are usually:

- Is the *initial distribution* (sale, airdrop, LP seeding) structured in a way that reads as a securities offering?
- Is *ongoing marketing* (Twitter, Discord, docs) undermining a clean initial structure by talking like an investment pitch?
- Are there secondary obligations — e.g., promising future airdrops, revenue share, buybacks — that look like ongoing securities-like promises?

Running an actual exchange, broker-dealer, or custody business is a separate and heavier question (state money-transmitter licenses, potential federal registration) — most protocol/token-launch founders are not in this bucket, but check explicitly rather than assuming.

## State-level note: Wyoming

Wyoming has the most developed crypto-specific state law in the US — DAO LLC statute (see `entity-structures.md`), and historically the most crypto-friendly banking charter framework (Wyoming SPDI). Doesn't change federal securities exposure, but matters for the entity-structure conversation if part of the team is US-based and wants an onshore option.

## Regulatory landscape note

US crypto policy has been actively shifting (legislative proposals like the Lummis-Gillibrand framework, SEC posture changes across administrations, potential market-structure legislation). This is the fastest-moving jurisdiction covered here. Don't rely on any specific characterization of "current SEC posture" without checking a current source — what was true even 6-12 months ago may not be now. See `resources.md` and prefer web search for "current SEC crypto enforcement posture" type questions over this file's static content.

## Handoff to counsel — bring this

- Draft of how the token will actually be marketed (docs, website copy, social posts) — not just the legal whitepaper
- Distribution plan: who gets tokens, how, in exchange for what
- Any team commitments around future token actions (buybacks, burns, revenue share)
- Where the core team and target users actually are

See SKILL.md for the standard disclaimer. This file especially: it describes the *framework* regulators and courts use, not whether any specific token passes or fails it.
