# Map sharing between players

Two human-only diplomatic actions from upstream: **Share Maps With Player** (one
area next to what the recipient knows) and **Share All Maps With Player**.

December 22, 2026 fixes:

- Both actions now have message types and the message text they were missing.
  Startup logged `Failed to find message type` for them, and the messages fell
  back to placeholder text.
- Neither action offers our own country as the recipient.
- Share All Maps lists only players who are missing an area we know.

Files: `in_game/common/country_interactions/share_maps_with_player.txt` and
`share_all_maps_with_player.txt`,
`main_menu/gui/messagetypes/bismarck_share_maps_messagetypes.txt`,
`main_menu/localization/english/share_maps_with_players_l_english.yml`.

**Not yet run in EU5.** Checksums are unknown. Check that startup logs no missing
message type, that the recipient lists are right, and that both messages read well.
