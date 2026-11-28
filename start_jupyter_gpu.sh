#!/bin/bash
# Start a Jupyter server on the GPU node of an existing Slurm allocation.
# Usage: ./start_jupyter_gpu.sh <JOBID> [PORT]
# Then in VS Code: Select Kernel -> Existing Jupyter Server -> paste the URL printed in jupyter_gpu.log
set -euo pipefail
JOBID=${1:?usage: $0 <JOBID> [PORT]}
PORT=${2:-8899}
PROJ=/storage/homefs/kr23w045/hf-agents-project
NODE=$(squeue -h -j "$JOBID" -o %N)
cd "$PROJ"
PATH="$PROJ/.venv/bin:$PATH" nohup srun --jobid="$JOBID" --overlap --ntasks=1 \
  "$PROJ/.venv/bin/python" -m jupyter server \
    --no-browser --ip=0.0.0.0 --port="$PORT" --ServerApp.root_dir="$PROJ" \
  > "$PROJ/jupyter_gpu.log" 2>&1 &
echo "Started Jupyter on $NODE:$PORT (log: $PROJ/jupyter_gpu.log)"
