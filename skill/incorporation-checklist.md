# Incorporation Checklist — Practical Steps

A practical walk-through of the *process* of setting up an entity (or multi-entity structure), once a founder has a rough sense of which structure fits from `entity-structures.md`. This is operational/logistical guidance — not legal advice about which structure to choose.

## Before talking to a registered agent or lawyer

Have rough answers ready for:

1. Where do the founders/core team actually live (citizenship + tax residency, not just "where we feel based")?
2. Is there a token? If yes — live yet, or planned? See `red-flags.md` for the marketing/design questions that matter here.
3. Rough fundraising plan — equity (SAFE/priced round), SAFT, public token sale, no external funding yet?
4. Target users — which countries/regions matter most? (Drives which `jurisdiction-*.md` files matter.)
5. Will the entity ever custody user funds or run anything exchange-like? (Drives whether a licensing question, not just an entity question, is in play.)
6. Existing entity already in place? (Common to start with a simple onshore entity, then add an offshore Foundation/opco layer later — that migration is its own process with its own pitfalls, e.g. asset transfer, IP assignment, tax triggers.)

## Typical sequence for a Cayman Foundation + BVI opco structure

(Sequence only — see `entity-structures.md` for why this pattern exists, and get current costs/timelines from a registered agent, since these move.)

1. Engage Cayman/BVI counsel or a registered agent with crypto-specific experience — generic offshore agents without crypto experience often miss VASP-regime implications
2. Draft Foundation bylaws/charter — defines governance (council/supervisor structure), purpose, and how it relates to the opco
3. Incorporate the Foundation Company in Cayman
4. Incorporate the BVI (or Cayman) operating company underneath, owned/directed by the Foundation
5. Set up the onshore "labs" entity if one doesn't already exist (often the pre-existing Delaware/etc. company the team started with) — draft the services/IP agreement between labs co and the Foundation/opco
6. Open banking — flag this early, not last; crypto-aware banking is still limited to specific jurisdictions/banks and can be the longest step
7. If the entity will do anything beyond pure token issuance (custody, exchange-like activity), assess Cayman VASP licensing requirements before, not after, launching that activity
8. Ongoing: annual registered agent/filing fees per entity, economic substance filings (Cayman/BVI both have economic substance requirements), and bylaws-required governance actions (council meetings, etc.)

## Common founder mistakes this checklist exists to prevent

- Setting up the offshore structure *after* already running a public token sale through a Delaware C-Corp — much harder to unwind than to do in the right order
- Assuming "offshore entity" removes a US-resident founder's personal US tax/securities exposure — it generally doesn't; founder residency creates its own exposure regardless of entity location
- Skipping the banking conversation until after incorporation, then discovering no bank will open an account for the structure
- Treating the Foundation's "no shareholders" structure as meaning "no one is accountable" — councils/supervisors still have real fiduciary-style obligations under Cayman foundation law, and treating the structure as ownerless-in-practice (not just ownerless-in-form) is its own red flag (see `red-flags.md` on decentralization-as-marketing-label)

## Handoff to counsel

This checklist is meant to be walked through *with* counsel, not instead of them — registered agents can execute the mechanical incorporation steps, but the bylaws/governance drafting, the labs-co agreement, and the licensing assessment need a lawyer who knows the current Cayman VASP scope and the project's specific facts.

See SKILL.md for the standard disclaimer.
