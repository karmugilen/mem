# 2026-07-10

- 09:12 shopapp: got JWT auth working end-to-end on login route
- 09:40 shopapp: decided: SQLite over Postgres — single-user desktop app, no ops burden
- [ ] shopapp: fix JWT expiry check in auth.py
- 11:05 shopapp: tests: 3 fail, all JWT expiry
  ```
  FAILED tests/test_auth.py::test_expired_token - AssertionError
  FAILED tests/test_auth.py::test_refresh_after_expiry
  FAILED tests/test_api.py::test_protected_route_expired
  ```
- [x] shopapp: fix JWT expiry check in auth.py
- 14:20 otherapp: decided: ship v0.1 without dark mode — need user feedback first
- 18:00 [SLEEP] shopapp: stick with SQLite for single-user tools
- 18:05 [DREAM] shopapp: multi-user later would force a painful Postgres migration
