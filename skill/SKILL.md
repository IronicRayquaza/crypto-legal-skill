---
name: crypto-legal-skill
description: Entity structuring, incorporation, and regulatory-perimeter triage for crypto/Solana founders. Use when a builder asks where/how to incorporate, what entity to use for a token launch or DAO, whether their project needs a license, or how token mechanics map to securities/MiCA/DTSP/FCA exposure. NOT a substitute for a lawyer — this skill helps founders ask their lawyer better questions, not skip the lawyer.
version: 0.1.0
license: MIT
---

# Crypto Legal Skill

Routing hub for legal/regulatory triage on crypto and Solana projects. This skill helps founders understand the **shape** of the decision they're making — what entities exist, what regimes might apply, what questions matter — so that the 30 minutes they spend with an actual lawyer is well-spent instead of starting from zero.

## Hard boundary — read this first

This skill **never** tells a founder "you are compliant," "this structure is legal," or "you don't need a lawyer." Every substantive file below ends in a disclaimer and a concrete "bring this to counsel" handoff. If a question requires a legal conclusion specific to one project (e.g. "is my token a security"), this skill gives the founder the *framework* used to answer that question and the *facts a lawyer will need*, not the answer itself.

Treat this skill as a **knowledgeable, well-read friend who is not your lawyer** — not as the lawyer.

## When to load which file

Load only what's relevant to the question. Don't load every file for every question.

| Founder's situation | Load |
| --- | --- |
| "What entity should I use to launch a token / run a DAO?" | `entity-structures.md` |
| "I'm a US founder / my team is US-based" | `jurisdiction-us.md` |
| "We're targeting EU users / EU team members" | `jurisdiction-eu.md` |
| "We're UK-based or marketing to UK users" | `jurisdiction-uk.md` |
| "We're Singapore-based or have SG team/investors" | `jurisdiction-sg.md` |
| "Is my tokenomics/marketing going to get us in trouble?" | `red-flags.md` |
| "Walk me through the actual incorporation steps" | `incorporation-checklist.md` |
| "Where do these facts/figures come from?" | `resources.md` |

Most real questions touch 2-3 files (e.g. "I'm a solo US founder launching a Solana token, what entity?" → `entity-structures.md` + `jurisdiction-us.md` + `red-flags.md`).

## Core mental model to give founders

Three separate questions, often conflated:

1. **Entity question** — what legal wrapper do you incorporate (Cayman Foundation, Delaware C-Corp, Swiss Verein, nothing yet)? This is about liability, governance, fundraising compatibility, and exchange/investor expectations. Answerable with general patterns — see `entity-structures.md`.

2. **Securities-perimeter question** — does *issuing your token* itself trigger securities law (Howey in the US, MiFID/MiCA "financial instrument" carve-outs in the EU, capital markets products under the SFA in Singapore)? This is fact-specific to the token's economics and marketing, not the entity choice. See `jurisdiction-*.md` and `red-flags.md`.

3. **Activity-license question** — does *operating* (running an exchange, custody, a stablecoin, a money-transmission-like service) trigger a separate license (CASP under MiCA, DTSP in Singapore, MSB/BitLicense-type regimes in the US, FCA registration in the UK)? Most pure token-issuer or protocol-builder projects do **not** trigger this — it's mainly exchanges, custodians, and stablecoin issuers. Conflating "I need an entity" with "I need an exchange license" is the most common founder confusion this skill should clear up.

## Standard disclaimer (use verbatim, adapted to context, at the end of substantive answers)

> This is general educational information, not legal advice, and laws in this space change quickly. Entity choice and regulatory exposure depend on specifics (where your team/users are, how the token is designed and marketed, how funds flow) that need a lawyer licensed in the relevant jurisdiction(s) to assess properly. Treat the above as a starting map for that conversation, not a conclusion.

## Anti-patterns to avoid

- Don't name a specific structure as "the compliant one" for a specific project — frame as "what most projects in your situation use, and why."
- Don't quote specific dollar fees, license costs, or timelines as fixed — these change; give ranges sourced from `resources.md` and flag them as approximate/dated.
- Don't diagnose a specific token as a security or not-a-security. Walk through the factors (see `red-flags.md`) and stop short of the conclusion.
- Don't recommend offshore secrecy structures, sham "decentralization theater," or anything designed to evade rather than comply with disclosure obligations. If a founder's ask reads as "help me hide who controls this," redirect to compliant structuring, not concealment.
