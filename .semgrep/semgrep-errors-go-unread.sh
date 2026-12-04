#!/bin/sh
# Test for .semgrep/semgrep-errors-go-unread.yaml (semgrep --test): a scan whose errors no one reads
# is caught; one failing on errors itself, or writing a report, isn't.
# test.yml's scan before ad-3kdej: Semgrep's plain output says the scan completed over an error.
# ruleid: semgrep-errors-go-unread
semgrep scan --metrics=off --error --config .semgrep/cloud-calls.yaml custom_components
# ruleid: semgrep-errors-go-unread
semgrep scan --config .semgrep --error --metrics off --quiet .
# ruleid: semgrep-errors-go-unread
semgrep scan --config .semgrep --baseline-commit "$base" --error \
	--metrics off --quiet || fails=1
# ruleid: semgrep-errors-go-unread
semgrep ci -q
# ruleid: semgrep-errors-go-unread
semgrep --quiet scan --config .semgrep .
# ruleid: semgrep-errors-go-unread
semgrep --config .semgrep --error .
# ruleid: semgrep-errors-go-unread
semgrep scan --config .semgrep . && echo --strict
# Since ad-3kdej.
# ok: semgrep-errors-go-unread
scan() { semgrep scan --metrics=off --error --strict --json-output semgrep.json "$@"; }
# ok: semgrep-errors-go-unread
semgrep scan --config .semgrep --json-output "$rep/tree.json" --error \
	--quiet .
# ok: semgrep-errors-go-unread
semgrep scan --config .semgrep --json --quiet . >"$rep/out.json"
# ok: semgrep-errors-go-unread
semgrep --sarif --config .semgrep . >"$rep/out.sarif"
# Not a scan: the rules' own tests, their directory, and the install.
# ok: semgrep-errors-go-unread
cd .semgrep && semgrep --test .
# ok: semgrep-errors-go-unread
semgrep --config .semgrep --test .
# ok: semgrep-errors-go-unread
pip install -r requirements_test.txt semgrep==1.186.0
# ok: semgrep-errors-go-unread
semgrep --version
