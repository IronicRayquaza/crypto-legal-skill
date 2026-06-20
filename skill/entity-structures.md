# Entity Structures for Crypto / Solana Projects

How founders typically wrap a protocol, token, or DAO in a legal entity (or entities). This file covers the *shape* of common structures — not which one is "right" for any specific project, which depends on facts a lawyer needs to assess.

## The core split: are you raising equity, or launching a token (or both)?

Most early Solana projects eventually need to answer two separable questions:

- **Who owns the company that builds the thing?** (equity question — investors, cap table, normal startup law)
- **Who controls / benefits from the token, and is the token itself a security?** (token question — different exposure entirely)

Founders who only set up a Delaware C-Corp and then issue a token *from* that C-Corp often create more securities-law surface area than founders who separate the two. That's the main reason the "Foundation + opco" pattern below became common — not because offshore is inherently better, but because separating token stewardship from the commercial entity changes how regulators, exchanges, and investors read the structure.

## Common structures

### 1. Plain Delaware (or other onshore) C-Corp — no token, or token issued later/separately

The standard startup structure. Works fine if:
- No token yet, or token is purely utility/access with no investment marketing
- Raising a normal equity round (SAFE/priced round) from VCs
- Team is comfortable with US tax/reporting

Doesn't by itself solve the "is our token a security" question — it just means that question hasn't been triggered yet, or needs to be handled via a separate token-issuing entity.

### 2. Cayman Foundation Company + BVI (or Cayman) operating company — the "catamaran" / "orphan structure"

The current market-standard pattern for token launches as of 2026. Two (sometimes three) entities:

- **Cayman Foundation Company** sits at the top. It's an "orphan structure" — no shareholders in the traditional sense, governed by its bylaws and a council/supervisor instead of owners. This is the entity that typically issues or controls the token, and its lack of conventional ownership is the point: it signals to exchanges and regulators that no single party "owns" the protocol the way a shareholder owns a company.
- **BVI Business Company** (or a Cayman exempted company) sits underneath as the operating/token-issuance vehicle — faster and cheaper to set up and run day-to-day than the Foundation itself.
- **Onshore "labs" company** (often Delaware or wherever the dev team is) — contracts with the Foundation/opco to actually build the software, employs the engineers, may hold IP. Deliberately kept outside the token structure itself.

Why projects use this:
- Industry-standard pattern by 2026 — ENS, Indigo Protocol, ssv.network and others have used Cayman Foundation structures; exchanges doing listing due diligence are used to seeing it and have diligence playbooks built around it
- Signals "no one owns the protocol" in a way that matters for both securities analysis and exchange listing decisions
- Cayman expanded its VASP (virtual asset service provider) licensing regime in 2025 — if the Foundation or opco does things like custody user assets or run a trading venue, it may now need a separate Cayman VASP license on top of basic incorporation. Pure token issuance without custody/exchange activity is a different, lighter analysis than running a venue.

Costs and timelines are not quoted here because they shift — get current figures from a registered agent or counsel; ballpark ranges in public guides as of early 2026 run from low five figures to build out the full multi-entity structure with ongoing annual maintenance fees per entity.

### 3. Swiss Verein / Stiftung (Foundation)

Older pattern (Ethereum Foundation, Cardano's IOG-adjacent entities historically used Swiss structures). Still used, especially by projects wanting Swiss FINMA's relatively mature crypto guidance (Switzerland was early to publish a token taxonomy: payment, utility, asset tokens). Heavier and slower to set up than Cayman; more credible in some institutional/European contexts. Switzerland's SRO (self-regulatory organization, e.g. VQF) membership and a "crypto-institution" license framework are evolving — check current FINMA guidance before assuming a Swiss structure avoids licensing.

### 4. Marshall Islands DAO LLC

A legal-entity wrapper specifically for actually-decentralized DAOs (the Marshall Islands amended its LLC law to recognize DAOs as legal entities, member-managed via smart contract/token-holder vote rather than traditional managers). Useful when a project wants the DAO's governance structure itself to have legal personality (can sign contracts, hold assets, be sued/sue) rather than leaving token-holders personally exposed. Newer and less battle-tested in courts than Cayman/Delaware structures; banking access can be harder.

### 5. Wyoming DAO LLC

US-onshore equivalent of the Marshall Islands approach — Wyoming was the first US state to pass DAO-specific LLC legislation. Gives US-based DAOs a domestic legal wrapper instead of going offshore, at the cost of being subject to US law more directly (which may or may not be desired depending on the token's other exposure).

### 6. No entity yet ("we're pre-everything")

Legitimate answer for very early projects, but flag explicitly: operating without any entity means founders are personally exposed (unlimited personal liability) for anything the project does, including regulatory exposure. "We'll figure out the entity later" is a real and common choice, not a mistake — but founders should make it knowingly, not by default.

## Quick decision prompts to walk a founder through (not a verdict — inputs to the lawyer conversation)

- Is there a token at all yet, or just a protocol/product?
- If there's a token: is it marketed with any language about price appreciation, returns, "investment," staking yield funded by new buyers, or a roadmap that implies holder profit from team effort? (→ see `red-flags.md`)
- Where does the core team actually live and work? (Triggers home-jurisdiction exposure regardless of where the entity is incorporated — incorporating offshore doesn't remove a US-resident founder's US exposure.)
- Will the entity itself ever custody user funds, run a matching engine/exchange, or issue a stablecoin? (This is the activity-license question, not the entity question — see SKILL.md's three-question framework.)
- Is fundraising happening via SAFE/equity, a SAFT, a token sale, or some mix?
- Does the team want/need US VC money specifically (which can have its own structural preferences, e.g. wanting a Delaware entity somewhere in the stack)?

## Handoff to counsel

A founder walking into a lawyer's office with answers to the prompts above (even rough ones) gets a dramatically more useful first meeting than one who hasn't thought about it. That's this file's job — get them to that meeting prepared, not to skip it.

See SKILL.md for the standard disclaimer.
