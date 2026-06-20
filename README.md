# crypto-legal-skill

A Claude Code / agentic-coding skill that helps crypto and Solana founders think through **entity structuring and regulatory-perimeter triage** — before they talk to a lawyer, so that conversation is fast and useful instead of starting from zero.

> Part of the [Solana AI Kit](https://github.com/solanabr/solana-ai-kit) ecosystem. Built to slot into the kit's `skill/` hub alongside `solana-dev-skill`, `solana-game-skill`, and the rest of the `ext/` submodules.

## The problem this solves

Every crypto founder eventually hits the same wall: *"do I need to incorporate somewhere specific, and is what I'm building going to get me in regulatory trouble?"* Right now there is no skill in the Solana AI ecosystem that touches this — DeFi protocol skills, security-audit skills, and infra skills all exist in depth, but the **legal/compliance layer is a complete gap**. Founders either ignore it until it bites them, or burn an expensive first hour with a lawyer just establishing the basics of what entity types and regimes even exist.

This skill doesn't replace that lawyer. It makes the founder's first conversation with one dramatically more productive, by giving Claude (or any agent using this skill) a structured, current knowledge base of:

- Common entity structures used for token launches and DAOs (Cayman Foundation + BVI opco, Swiss Verein, Marshall Islands / Wyoming DAO LLC, plain C-Corp) and why projects pick each
- US (Howey test), EU (MiCA), UK (FCA/financial promotions), and Singapore (PSA/DTSP/SFA) regulatory landscapes, current to early/mid-2026
- A pattern-recognition guide for token-design and marketing choices that commonly trigger securities scrutiny — framed as risk-awareness, not as a guide to evading the rules
- A practical incorporation checklist and a structured handoff document generator for the actual lawyer meeting

## What this is *not*

This skill never tells you that your project **is** or **is not** compliant, that your token **is** or **is not** a security, or that you **do** or **don't** need a specific license. Those are fact-specific legal conclusions that require a real lawyer licensed in the relevant jurisdiction. What it gives you is the *framework* those questions get answered with, and the *specific facts* a lawyer will need — so you walk in prepared, not so you can skip the meeting.

If you're looking for a skill that will tell you "yes, launch it, you're fine" — this isn't it, and you should be suspicious of anything that claims to be.

## Structure

Follows the [solana-game-skill](https://github.com/solanabr/solana-game-skill) reference shape:

```
crypto-legal-skill/
├── README.md                    # This file
├── LICENSE                      # MIT
├── install.sh                   # Installer (personal/project/agents scope)
├── skill/
│   ├── SKILL.md                 # Entry point — routing hub + core mental model
│   ├── entity-structures.md     # Cayman Foundation+BVI, Swiss, Marshall Islands/Wyoming DAO LLC, C-Corp
│   ├── jurisdiction-us.md       # Howey test, SEC posture, Wyoming notes
│   ├── jurisdiction-eu.md       # MiCA — ARTs/EMTs, CASP licensing, utility-token exemption, 2026 deadlines
│   ├── jurisdiction-uk.md       # FCA registration, financial promotions regime
│   ├── jurisdiction-sg.md       # PSA vs. DTSP vs. SFA
│   ├── red-flags.md             # Token-design/marketing patterns that draw regulatory scrutiny
│   ├── incorporation-checklist.md  # Practical step-by-step + handoff prep
│   └── resources.md             # Primary sources + how to keep this current
├── agents/
│   └── crypto-legal-triage.md   # Agent that walks founders through the framework
├── commands/
│   └── legal-checklist.md       # /legal-checklist — generates a lawyer-ready handoff doc
└── rules/
    └── legal-boundary.md        # Auto-loading rule enforcing the no-conclusions boundary
```

Progressive loading: `SKILL.md` is small and routes to focused files by situation (see its routing table). Most real questions only need 2-3 files loaded, not the whole skill.

## Installation

```bash
git clone https://github.com/<your-fork>/crypto-legal-skill
cd crypto-legal-skill
./install.sh
```

Interactive prompts let you choose:
- **Personal** (`~/.claude/skills/`) — available across all your projects
- **Project** (`./.claude/skills/`) — scoped to one repo
- **Agents** (`./.agents/skills/`) — for non-Claude agentic tools

Non-interactive / CI usage:

```bash
./install.sh -y              # personal scope, installs agent/command/rule extras
./install.sh -y --project    # project scope
```

### As a submodule in solana-ai-kit

```bash
git submodule add https://github.com/<your-fork>/crypto-legal-skill ext/crypto-legal
```

Then reference it from the kit's `skill/SKILL.md` hub the same way `ext/solana-dev` or `ext/sendai` are referenced.

## Usage examples

```
"What entity should I use to launch a token on Solana?"
"I'm a solo US founder — do I need to worry about securities law for my token?"
"We're targeting EU and US users, what should our structure look like?"
"Walk me through setting up a Cayman Foundation for our DAO"
"Is our airdrop + staking yield design going to be a problem?"
"/legal-checklist" — runs the full structured triage and produces a handoff doc
```

## Why this fits the kit

- **MIT licensed**, ready to merge or submodule
- **Progressive/token-efficient** — SKILL.md is a thin router, substantive content loads only when relevant
- **Production-grade content** — sourced from current (2026) primary regulatory guidance (SEC, MAS, FCA, EU official sources) rather than generic web summaries; see `skill/resources.md` for sourcing and staleness-handling guidance
- **Genuinely novel** — confirmed against the kit's existing `ext/` submodules, `sendaifun/skills`, `solana-foundation/awesome-solana-ai`, and `solana.com/skills` before building: no existing skill in the ecosystem touches entity structuring or regulatory triage
- **Safety-conscious by design** — the rules file and the boundary baked into every content file prevent the skill from ever being used to generate a false sense of compliance, which is the main way a "legal skill" could do real harm if built carelessly

## Roadmap (good first PRs)

- `jurisdiction-uae.md` — VARA/DIFC, increasingly common for Solana projects
- `jurisdiction-ch.md` — dedicated Swiss FINMA file (currently only covered briefly in `entity-structures.md`)
- Token launch / securities-risk deep-dive as its own focused module (this v0.1 scoped to entity structuring first, per the seed listing's suggested phasing)
- Stablecoin-specific module (issuance, reserves, money transmission) — flagged as a separate phase in the original problem scope
- Localization: pt/es notes for Superteam Brazil's existing community (mirroring the pattern in `solana-glossary`)

## Contributing

1. Fork, branch as `feat/<scope>-<description>-<DD-MM-YYYY>`
2. Date-stamp any new time-sensitive figures (fees, deadlines, license counts)
3. New jurisdiction files should follow the existing `jurisdiction-*.md` structure
4. PRs that add legal *conclusions* rather than *frameworks* will be asked to revise — see `rules/legal-boundary.md`

## License

MIT — see [LICENSE](./LICENSE).

---

Disclaimer: this skill and its outputs are general educational information about legal and regulatory topics, not legal advice, and do not create an attorney-client relationship. Laws in this space change quickly. Always consult a lawyer licensed in the relevant jurisdiction(s) before making entity, fundraising, or token-design decisions.
