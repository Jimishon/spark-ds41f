#!/usr/bin/env bash
set -euo pipefail
cd "$HOME/work/spark-ds41f"
source .venv/bin/activate
source env/spark.env
: "${NODE_RANK:?export NODE_RANK=0/1/2}"
exec torchrun --nnodes=3 --nproc_per_node=1 --node_rank="$NODE_RANK" \
  --master_addr="$MASTER_ADDR" --master_port="$MASTER_PORT" main.py "$@"
