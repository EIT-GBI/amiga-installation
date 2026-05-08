#!/usr/bin/env bash
set -euo pipefail

uv run python prepare_amiga_data.py --input_file test_data/raw/260424_Syn61_pilot_1.txt
uv run amiga fit -i test_data/amiga/data/260424_Syn61_pilot_1.tsv
uv run amiga summarize -i test_data/amiga/data/260424_Syn61_pilot_1.tsv

echo "Please check the output files in test_data/amiga/data/ and test_data/amiga/figures/ to verify that the installation and processing worked correctly."
