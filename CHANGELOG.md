# Changelog

## 2.0.2 - 2026-04-09

- Preserve username casing everywhere it is displayed, including user selectors
- Add a centered user avatar between the clock and login fields when SDDM exposes a profile icon
- Move sleep, restart, shut down, and session controls into the blurred action area under the login form
- Improve default privacy behavior and make the form width configurable

## 2.0.1 - 2026-04-09

- Preserve username case when calling `sddm.login()` so non-lowercase usernames can authenticate correctly
- Add fork attribution for the original GitLab project in the README

## 1.0 - 2022-06-17

- It Lives!
- Forked from sddm-sugar-candy 1.6(?)
- Removed text from username field (sddm-sugar-candy#1)
- Fixed username and password font size (sddm-sugar-candy!17)
- Set default password character visibility to a saner value to prevent shouldersurfing
- Fixed portrait orientation layout
  - coincidentally fixed gaussian blur on Wayland, no idea what the resolution was, suspect import of QtQuick.Window.
