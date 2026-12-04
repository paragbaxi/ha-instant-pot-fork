# ha-instant-pot
Home Assistant integration for new Wi-Fi Instant Pots and all other smart appliances that use the "Instant Connect" app by Instant Pot Brands. The integration does not send your data anywhere other than to Instant Brands' servers. 

![Screenshot from Home Assistant for Instant pot Pro](/Screenshot_HA.png?raw=true "Screenshot")


To install it, go to HACS in Home Assistant, click the three dots > Custom Integration, and paste the link to this repository.

## This fork

A fork of [Lenger34/ha-instant-pot](https://github.com/Lenger34/ha-instant-pot), kept for a
6-quart Instant Pot Pro Plus, with two fixes offered back upstream:

- **Live status keeps moving past the first hour.** The pot's live feed reconnected with the
  sign-in it first had, which ends after about an hour, so status and time left stopped. This
  is [csreades](https://github.com/csreades/ha-instant-pot)'s fix (commit `c94794e`, kept with
  its author), which also fixes the Time Remaining countdown and Delay Start's unit.
- **A refused button press says so.** Start Cooking in manual mode sent an old sign-in and
  never read Instant's answer, and Start, a preset start, Cancel and Force Release Pressure
  returned quietly when Instant refused them. They now show the error in Home Assistant.

And two additions:

- **What the pot is running now, and when it ends.** Two sensors read the live feed: Active
  Program (its name, phase and live settings) and Cook End Time (a timestamp, for
  automations). The selects show what the next Start sends, not what the pot is doing. This is
  csreades's commit `b8108f1`, kept with its author.
- **Add cook time to a running cook.** The action `instant_connect.add_cook_time` (`minutes`,
  1 to 120, and `device_id` if you have more than one pot) adds minutes to what the pot is
  cooking now, read from its live feed. It sends Instant's `kitchenos:Command:Update` with the
  new cook time alone, as [seanlaidlaw](https://github.com/seanlaidlaw/homeassistant-instantpot)'s and
  [cchip201](https://github.com/cchip201/homeassistant-instantpot)'s forks do; the manual says settings
  can change at any time while it cooks. With nothing cooking it says so and sends nothing.

Tests: `pip install -r requirements_test.txt && pytest` (Python 3.14, Home Assistant's own
test kit). The rules in `.semgrep/` catch the two bugs' patterns; CI runs both.
