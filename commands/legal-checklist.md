---
description: Walk through entity-structuring and regulatory-perimeter triage for a crypto/Solana project, producing a structured handoff document for a lawyer.
---

# /legal-checklist

Runs a structured triage conversation using `crypto-legal-skill`, then produces a markdown handoff document the founder can bring to counsel.

## Steps

1. Load `skill/SKILL.md` for the routing framework and the three-question mental model (entity / securities-perimeter / activity-license).
2. Ask the founder (one at a time, don't dump all questions at once):
   - Where is the core team based (citizenship/residency)?
   - Is there a token? Live yet, or planned? If yes, how is it currently described/marketed?
   - Target users — which regions matter most?
   - Fundraising plan so far or planned (equity, SAFT, public sale, none yet)?
   - Will the entity ever custody funds or run anything exchange-like?
   - Any entity already in place?
3. Based on answers, load only the relevant `jurisdiction-*.md` files and `entity-structures.md`.
4. If a token exists or is planned, load `red-flags.md` and walk through the patterns conversationally — flag anything that matches, without concluding securities status.
5. Load `incorporation-checklist.md` if the founder is ready for practical next steps rather than just the conceptual framework.
6. Produce a handoff markdown document with sections: **Situation summary**, **Entity patterns discussed**, **Jurisdictions flagged**, **Red flags noted (if any)**, **Specific questions for counsel**, **Standard disclaimer**. This is the deliverable — it should be specific enough that a lawyer reading it cold understands the project's situation in two minutes.

## Output

A single markdown file the founder can save and bring to their first call with a lawyer. Don't pad it with generic disclaimers beyond the one standard disclaimer block — the value is in the specificity of the situation summary and the questions list.
