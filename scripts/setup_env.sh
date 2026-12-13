#!/bin/bash
set -e
mkdir -p data/raw data/processed reports
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
curl -L -o data/raw/online_retail_II.xlsx https://archive.ics.uci.edu/ml/machine-learning-databases/00502/online_retail_II.xlsx
echo "Setup complete."
