# Supply carts and army food

Makes supply carts (the `army_auxiliary` line: camp followers, supply carts, supply convoy, baggage train, wagon train, logistics corps) worth bringing on campaign, and adds a small logistics progression to army food use. Requested by David on December 16, 2026: carts empty quickly and then do nothing, so armies should eat a little less, ideally scaling with military advances.

## Behavior

| Change | Vanilla | Bismarck |
|---|---|---|
| Army food consumption from each age's supply depot advance (Renaissance, Discovery, Absolutism, Revolutions) | none | `food_consumption_modifier = -0.05` each |
| Cart food storage (`army_auxiliary.food_storage_per_strength`) | 3000 | 4000 |
| Army food lost on retreat (`NCombat.FOOD_PERCENTAGE_LOST_AT_RETREAT`) | 0.5 | 0.25 |

With vanilla's -10% from `military_administration` (Age of Reformation), the cumulative logistics bonus is -5% Renaissance, -10% Discovery, -20% Reformation, -25% Absolutism, -30% Revolutions. The Supply Trains military choice (-10%) still stacks on top.

Expected effect, from the vanilla values rather than a game run: a 10-infantry, 1-cart Renaissance army stores 50 food in its infantry and 300 (now 400) in the cart. On its own food it lasts about 1.35x as long as vanilla in the Renaissance, 1.6x in the Reformation, and 1.85x by Revolutions. The supply limit, the over-limit food penalty (`MAX_FOOD_CONSUMPTION_PENALTY`, up to 4x), levy and mercenary food modifiers, and attrition are unchanged, so oversized stacks still starve.

Vanilla reference values are kept in the project notes; the source mirror is HLJSXK/eu5-modding-base `reference_game_files` at `b62f249` (EU5 1.4.7+).

## Files

- `in_game/common/advances/zz_bismarck_logistics.txt`: four `INJECT`s, each adding a field the vanilla advance does not have.
- `in_game/common/unit_categories/zz_bismarck_auxiliary.txt`: `REPLACE:army_auxiliary`, the full vanilla category with only the storage value changed. A `REPLACE` is used because injecting an existing field may leave both values active (see [Vanilla overrides](AGENT_OVERRIDE_AUDIT.md)).
- `loading_screen/common/defines/bismarck_supply_defines.txt`: the retreat define.

The unchanged vanilla category and define are in a separate baseline commit before the feature commit.

## Validation

**Unverified.** The change was written in a cloud session with no EU5 install. Checked statically only: the INJECT targets and the replaced category match the vanilla mirror, the files are UTF-8 with BOM, and no other file in the mod touches these definitions. Game checksum (debug on and off): unknown, not yet run.

Still to test in game with the production playset:

- Startup log has no errors at the three new files, and `REPLACE:army_auxiliary` is accepted by the unit category database.
- An army with a cart shows the larger food capacity, and the Military > Advances tooltips for the four supply depot advances list the food consumption bonus.
- After researching a supply depot advance (console `research_advance` or normal research), the army food consumption tooltip falls by 5%.
- A lost battle leaves about three quarters of the army's food.
- At least three unpaused in-game months with monthly updates afterward.

## Limitations

- Cart recruitment limits and cart combat losses (`damage_taken = 1.25`) are unchanged.
- The AI army composition weight for auxiliaries is unchanged, so the AI may not bring more carts.
- Not tested in multiplayer.
