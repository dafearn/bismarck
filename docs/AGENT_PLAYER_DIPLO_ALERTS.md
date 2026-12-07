# Player diplomatic alerts (issue #8)

**Status: implemented, NOT verified in game.** No EU5 installation was available when this was written, so there is no
runtime test, no screenshot and no checksum. Everything under "Validation" is static. A human tester has to run the
checklist at the end before this is released.

## Behaviour

When a diplomatic offer or request needs an answer, vanilla shows a small green banner (flag plus action icon) in the
alert row under the top bar. It looks the same whether an AI or another player sent it, so a busy player misses it.

With this change, a diplomatic banner whose counterpart country is controlled by a human:

- blinks: a red alert banner fades in and out over the green one, about once a second, for as long as the banner exists;
- has a pulsing halo around it (the tutorial highlight texture);
- plays the country message popup sound when the highlight appears, on top of the normal alert sound.

Banners from AI countries are unchanged. The banner keeps its vanilla clicks, tooltip, position and size, so the alert
row layout does not move. The same highlight is applied to the call-to-arms banner when the caller is human.

It covers whatever the engine shows through the `diplo_alert` banner: alliance offers, scripted relation offers and
requests (including `bismarck_vision_alliance`), and country interactions that wait for the recipient's answer. Peace
offers are not included; they already arrive as a popup window (`peace_message_popup` in vanilla `messages.gui`).

## Affected files

- `in_game/gui/alertmanager.gui`: **whole-file override** of the vanilla file (about 8,000 lines). Our changes are:
  - a one-line header comment and a UTF-8 BOM;
  - template `bismarck_player_diplo_highlight`, added after `green_diplo_icon`;
  - six lines in `alert_action` `call_ally_alert` and six in `button` `diplo_alert` that use the template and set its
    `visible` to `[CallAllyAlert.GetCountry.HasHumanController]` / `[DiploAlert.GetCountry.HasHumanController]`.

  Commit `Vanilla EU5 v1.4.7: alert manager GUI baseline` holds the unchanged vanilla file, so
  `git diff <baseline> -- in_game/gui/alertmanager.gui` shows only our 121 added lines. No vanilla line is changed or
  removed.

No localization, script, define or asset was added.

### Maintenance

GUI files override by whole relative path; there is no `INJECT`/`REPLACE` for `.gui`. This file therefore has to be
re-synced whenever a game patch changes `alertmanager.gui`: copy the new vanilla file, commit it as a baseline, and
reapply the three hunks. It also conflicts with any other mod that replaces `alertmanager.gui`.

The baseline came from a text mirror of the game files, not from an installed game. That mirror's `ingame_topbar.gui` is
byte-identical to the 1.4.7 baseline already in this repository, but the mirror does not record an exact build. Mirror
SHA256 of `alertmanager.gui`: `a765a7827b856bef4070af62ef23318c6c65b5573a6f38a758cc781bcc6b3e04`. **Compare this against
the installed 1.4.7 file before release**; if it differs, redo the baseline from the installed file.

## Where each piece was confirmed

| Used | Confirmed in |
| --- | --- |
| `DiploAlert.GetCountry`, `CallAllyAlert.GetCountry` | engine dump `data_types_uncategorized.txt`; vanilla `alertmanager.gui` (flag `datacontext` in both banners) |
| `Country.HasHumanController` | engine dump `data_types_uncategorized.txt`; vanilla `declare_war_lateralview.gui` (`DeclareWarAlly.GetCountry.HasHumanController`) |
| looping animation: `trigger_on_create = yes`, states chained with `next`, animated `alpha` | vanilla `tutorial_highlight.gui` (`tutorial_highlight_widget_anim`) |
| `size = { 100% 100% }` + `parentanchor = center` + `alwaystransparent = yes` child | vanilla `tutorial_highlight.gui` (`highlight_widget`) |
| `state = { name = _show start_sound = { soundeffect = ... } }` and the two sound names | vanilla `loading_screen/gui/shared/sounds.gui` (`snd_UI_popup_show`) and `messages.gui` (`country_message_popup`) |
| `gfx/interface/alerts/alert_red.dds` and its sprite borders | vanilla `alertmanager.gui` (template `red_alert`) |
| `effect_tutorial_highlight.dds` background values | vanilla `tutorial_highlight.gui` (`tutorial_highlight_widget_bg`), inlined |
| `Animation_Curve_Default` | vanilla `main_menu/gui/shared/main_menu_animation.gui` |
| `using = <template>` followed by `blockoverride` on the instance | vanilla `messages.gui` (`using = message_template` + `blockoverride`) |

## Alternatives considered

- **Message settings (popup + pause).** Not possible. `main_menu/gui/messagetypes/00_messagetypes.txt` only has message
  types for outcomes (`ACCEPT_SCRIPT_DIPLOMACY_*`, `DECLINE_SCRIPT_DIPLOMACY_*`, `PEACEACCEPT`, ...). There is no message
  type for an offer that is still waiting for an answer; those are raised by code as `DiploAlert` banners only.
- **Scripted popup or event on proposal.** Not possible. `on_actions.log` has no on_action for a diplomatic offer being
  sent or received. The scripted relation readme only offers `offer_effect` / `request_effect`, which run when the offer
  is *accepted*, and country interactions only have `effect` / `reject_effect`. Nothing runs at send time, so script
  cannot fire an event, set a variable or raise a custom alert for the recipient.
- **`dangerous_relation = yes`.** Raises an alert when someone already *has* the relation with you. It does not concern
  pending proposals.
- **Alert sound define.** `NAlertAudio.ALERT_APPEAR_DIPLO` in the defines sets the sound for every diplomatic banner.
  Changing it is a one-line targeted override, but it cannot tell human senders from AI ones, so AI offers would get
  louder too. Not done; it remains a cheap fallback if the GUI sound does not work.
- **Bigger banner or text label.** The alert row has a fixed height and banners are 45 px wide. Resizing one banner
  would shift or overlap its neighbours, so the highlight is drawn inside and just around the existing banner instead.
- **Separate small GUI file redefining `diplo_alert`.** Rejected: a duplicate top-level widget name relies on undocumented
  load-order behaviour. The whole-file override is the same approach as `in_game/gui/ingame_topbar.gui`.

## Limitations and open questions

- Unverified in game (see top). A GUI syntax or data error would show in `error.log` and could break the highlight or,
  at worst, the two banners it is attached to.
- The highlight keys on the counterpart country being human-controlled. It therefore also applies to any other
  `DiploAlert` banner about a human country (for example a warning that a relation is about to be broken), not only to
  offers. Whether `HasHumanController` is true for a country whose player is disconnected or hot-joined is unknown.
- The sound is tied to the highlight widget's `_show` state. It is not known whether that fires when the widget is
  created already visible, or whether the engine re-creates alert banners often enough to repeat the sound.
- If several players send offers at once, every banner blinks; they are not synchronised.
- No per-player setting turns it off.
- Peace offers and outcome messages (accepted, declined) are untouched.

## Validation

Static checks only, on the committed file:

- braces balanced (2129 open, 2129 close, comments and strings stripped);
- every vanilla line of the baseline is still present, in order; the diff against the baseline is additions only;
- file starts with a UTF-8 BOM, LF line endings like the baseline.

Game version, checksums (debug on/off), active mods and `error.log` findings: **not captured, no game run.**

### Checklist for a human tester

Multiplayer with two humans (A and B) on the production mod, debug mode off for the final checksum.

1. Load to the map. Search `error.log` for `alertmanager.gui` and `bismarck_player_diplo`; there should be no new
   errors compared with a run without this file.
2. B sends A an alliance offer. On A's screen the green banner should blink red with a halo and a popup sound should
   play once. Left click, ctrl+click, right click and the tooltip should behave as in vanilla.
3. Repeat with the vision alliance (`bismarck_vision_alliance`) and one country interaction that needs acceptance.
4. Let an AI country send A an offer (or wait for one). Its banner must look and sound exactly like vanilla.
5. B, allied to A, calls A into a war. The call-to-arms banner should blink; an AI ally's call should not.
6. With a blinking banner on screen, open and close a side panel, hide and show the UI, and let several other alerts
   appear. Note whether the sound repeats and whether the halo covers neighbouring banners unacceptably.
7. Answer the offer. The banner and highlight should disappear with the vanilla sound.
8. Unpause and play at least three in-game months with a highlighted banner pending, then record the date range,
   checksums (debug on and off) and log findings here.
