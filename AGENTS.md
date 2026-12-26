# AGENTS.md

## Scope

Public recipes for Kuroshiro and TRMNL. Follow `STYLE.md` for every recipe.

- Keep personal details (names, places, hosts, entity IDs, tokens) out of every
  file: use custom fields with neutral defaults, and made-up sample data in
  `.trmnlp.yml`.
- `src/shared.liquid` links to the root `shared.liquid`, and some
  `src/transform.js` files link to `home-assistant.js`. `mise run build` resolves
  the links, so import the zips rather than running `trmnlp push`.
- A recipe's `name` never changes: `mise run upload` finds the installed copy in
  Kuroshiro by it.
- Kuroshiro sends a recipe's headers to every URL it polls, so never mix Home
  Assistant with other hosts in one recipe.
- `trmnlp` runs in UTC and Kuroshiro in its own time zone; poll for ISO dates
  rather than timestamps where only the day matters.

## Verification

Preview every changed recipe at all three sizes in `STYLE.md`, and get owner
approval before changing a design or running `mise run upload`.
