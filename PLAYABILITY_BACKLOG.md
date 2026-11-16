# Playability Backlog

Prioritized around the basic loop: eat, gain useful rewards, grow or unlock something, and see the result in play.

## P0 — Make eating rewards consistent

**Problem:** Creature data defines reward fields such as `GM_type` and `GM_dropped`, while the player’s eating code awards material using the creature name and reads `GM_reward`. The material names also disagree (`hunter` versus `spitter`). This can award the wrong resource or fail when consuming a hunter.

**Done when:** Eating every supported creature grants its configured energy and genetic material to a valid resource balance, with no missing-key errors. The menu displays the updated balances.

## P1 — Make growth visible when eating

**Problem:** Eating increases the player’s mass value, but does not refresh the player’s scale or camera zoom. The player can become mechanically heavier without a visible growth response.

**Done when:** Eating updates the player’s displayed size and camera framing, while respecting the mass cap.

## P1 — Wire the grow and ability controls

**Problem:** The pause menu shows controls for growing and unlocking Dash, Regenerate, and Enzyme, and the game manager has corresponding progression functions, but the buttons are not connected to them.

**Done when:** Each control checks the configured resource cost, spends resources only when affordable, and updates its label/state. Growing changes the player’s mass and next cost; unlocking an ability makes it usable in play.

## P2 — Keep the energy HUD in sync with growth

**Problem:** The HUD creates energy icons once at startup, while growing increases the player’s maximum energy. The display can therefore stop representing the player’s actual capacity.

**Done when:** The HUD adds or updates icons whenever maximum energy changes and continues to show current energy correctly.

## P2 — Implement or defer Enzyme

**Problem:** Enzyme is listed as an unlockable ability, but its script is currently an empty stub. An unlockable action without an effect makes progression feel incomplete.

**Done when:** Enzyme has a defined, usable gameplay effect and cost, or it is clearly marked unavailable in the menu until implemented.

## Basic-loop completion check

- Eat algae and a smaller creature; confirm energy, genetic material, player size, and HUD feedback update.
- Earn enough material to grow and unlock an ability; confirm costs and balances update correctly.
- Use each unlocked ability in play and confirm the game resumes normally after closing the menu.
- Confirm being eaten still restarts the tide-pool level cleanly.
