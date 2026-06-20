# EU Jurisdiction Notes (MiCA)

Scope: founders with EU team members, EU users, or EU fundraising. MiCA (Markets in Crypto-Assets Regulation) is the unifying framework here — it replaced a patchwork of national rules with one EU-wide regime, and it's the most comprehensive crypto-specific regulation covered in this skill.

## Two separate things MiCA regulates

1. **Issuing a crypto-asset** (the token side)
2. **Providing crypto-asset services** — exchanges, custody, brokerage, etc. (the CASP/activity side — "Crypto-Asset Service Provider")

Same split as the general framework in SKILL.md: most token-launch founders are issuers, not CASPs, unless they're also running an exchange/custody business.

## Token issuance under MiCA

Crypto-assets are sorted into categories with different obligations:

- **Asset-Referenced Tokens (ARTs)** and **E-Money Tokens (EMTs)** — stablecoins, essentially. Heaviest obligations: reserve requirements, capital requirements, authorization. If a project is issuing anything pegged to a currency or basket of assets, this is the bucket to check first.
- **Utility tokens** — tokens that grant access to a good or service the issuer currently provides (not a future promise). These get an exemption from the public-offering whitepaper/authorization requirements *if* the access is to something actually live, not "coming soon." This is a meaningful exemption but is read narrowly — a token framed as future access tends not to qualify.
- **Everything else** (the general "crypto-asset" catch-all) — still requires publishing a MiCA-compliant whitepaper before a public offer or trading-venue admission, disclosing risks, tech, and project details, with marketing materials required to match the whitepaper. There are offering-size exemptions (e.g., offers under a low-six-figure euro threshold over 12 months, or offers to fewer than ~150 EU persons, or offers solely to qualified investors) — check current thresholds, these are the kind of figures that get revised.

## CASP licensing (the activity side)

If a project provides crypto-asset services — operating a trading platform, custody, brokerage, exchange between crypto and fiat or between crypto-assets, transfer services — it needs CASP authorization from a national regulator, with capital requirements that scale by service type (lower for advisory, higher for custody/exchange/trading-platform operation). Third-country (non-EU) firms generally cannot serve EU customers without an EU CASP entity — there's no broad equivalence regime.

One CASP authorization passports across all 27 EU member states.

## The transitional deadline — relevant right now

MiCA's CASP provisions have applied since December 30, 2024. Firms operating before that date under national law got a transitional/grandfathering window, with member states choosing periods up to 18 months — meaning **July 1, 2026** is the outer deadline by which all such firms across the EU must hold full MiCA authorization. Given today's date, this deadline is imminent — if a founder mentions an existing EU operation running on a national license, flag that the grandfathering window may be closing or closed depending on their specific member state's chosen transition period.

## What doesn't fall under MiCA

- NFTs, unless fractionalized or fungible in a way that makes them function like fungible crypto-assets
- DeFi protocols with no identifiable operator/intermediary (genuinely decentralized protocols) — though the EU has signaled it's developing separate rules for this space, so "no operator" is not a permanent safe harbor
- Crypto-assets that qualify as MiFID II financial instruments (a different, older EU securities framework) — these are excluded from MiCA but caught by MiFID II instead, which is its own analysis

## Handoff to counsel — bring this

- Whether the token is pegged to anything (currency, basket, asset) — determines ART/EMT analysis immediately
- Whether the underlying product/service is live or still being built — determines utility-token exemption eligibility
- Whether any EU entity in the structure does anything beyond pure issuance (custody, exchange, trading venue)
- If there's an existing EU operation: which national regime it currently operates under and that member state's specific MiCA transition deadline

See SKILL.md for the standard disclaimer.
