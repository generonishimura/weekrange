# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

A single bash script (`weekrange.sh`) that outputs Monday~Friday date ranges for weeks relative to the current week. Uses macOS BSD `date` command (`-v` flag).

## Usage

```bash
bash weekrange.sh              # Current week's Mon~Fri
bash weekrange.sh -b 2         # Current week + 2 weeks before
bash weekrange.sh -a 1         # Current week + 1 week after
bash weekrange.sh -ba 2        # 2 weeks before through 2 weeks after
```

## Notes

- macOS-only: relies on BSD `date -v` for date arithmetic (not compatible with GNU date).
- Output format: `YYYY/MM/DD~YYYY/MM/DD` (one line per week, Mon~Fri).
