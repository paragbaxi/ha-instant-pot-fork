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

Tests: `pip install -r requirements_test.txt && pytest` (Python 3.14, Home Assistant's own
test kit). The rules in `.semgrep/` catch the two bugs' patterns; CI runs both.
