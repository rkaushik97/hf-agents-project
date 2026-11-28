# hf-agents-project
code related to hugging face agents course

# Setup project env and GPU allocation

- Env: `uv venv .venv && source .venv/bin/activate`
- Install: `uv pip install <package>`
- GPU (tmux): `salloc --partition=gpu --qos=job_gpu_preemptable --gpus-per-node=rtx4090:1 --cpus-per-task=8 --mem=40G --time=24:00:00`
- Jupyter: `srun --jobid=$(squeue -u $USER -h -o %i | head -1) --overlap .venv/bin/python -m jupyter server --no-browser --ip=0.0.0.0 --port=8899`
- VS Code: Select Kernel → Existing Jupyter Server → paste link → **hf-agents (.venv, GPU)**

