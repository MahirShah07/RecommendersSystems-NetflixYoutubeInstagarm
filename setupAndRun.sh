#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Link/mount Dataset and outputs in WSL for seamless compatibility
if [ -d "$SCRIPT_DIR/Dataset" ]; then
    mkdir -p "$SCRIPT_DIR/recsysStudy/Dataset" "$SCRIPT_DIR/recsysStudy/multiSeedOutputs" "$SCRIPT_DIR/outputs" 2>/dev/null || true
    if ! mountpoint -q "$SCRIPT_DIR/recsysStudy/Dataset"; then
        mount --bind "$SCRIPT_DIR/Dataset" "$SCRIPT_DIR/recsysStudy/Dataset" 2>/dev/null || true
    fi
    if ! mountpoint -q "$SCRIPT_DIR/recsysStudy/multiSeedOutputs"; then
        mount --bind "$SCRIPT_DIR/outputs" "$SCRIPT_DIR/recsysStudy/multiSeedOutputs" 2>/dev/null || true
    fi
fi

echo "==============================================================================="
echo "  Recommender Systems: GPU Environment Setup and Launcher (WSL / Linux)        "
echo "==============================================================================="
echo ""

# -----------------------------------------------------------------------------
# Step 1: Detect or Install Python 3.12 & uv package manager
# -----------------------------------------------------------------------------
echo "[1/5] Ensuring Python 3.12 and package tools are available..."

if ! command -v uv &>/dev/null; then
    echo "[*] Installing uv package manager..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    export PATH="$HOME/.local/bin:$PATH"
    if [ -f "$HOME/.local/bin/uv" ]; then
        cp "$HOME/.local/bin/uv" /usr/local/bin/ 2>/dev/null || true
    fi
fi

if ! command -v python3.12 &>/dev/null; then
    echo "[*] Installing Python 3.12 via uv..."
    uv python install 3.12
    PY312_PATH="$(uv python find 3.12 2>/dev/null || echo "")"
    if [ -n "$PY312_PATH" ]; then
        ln -sf "$PY312_PATH" /usr/local/bin/python3.12 2>/dev/null || true
    fi
fi

echo "[OK] Python 3.12 ready: $(python3.12 --version 2>/dev/null || uv run --python 3.12 python --version)"
echo ""

# -----------------------------------------------------------------------------
# Step 2: Virtual environment setup
# -----------------------------------------------------------------------------
echo "[2/5] Setting up virtual environment..."
VENV_DIR="$HOME/.venvs/recommender-sys"
mkdir -p "$HOME/.venvs" "$HOME/.virtualenvs"

if [ ! -f "$VENV_DIR/bin/python" ]; then
    echo "[*] Creating GPU virtual environment at $VENV_DIR..."
    uv venv "$VENV_DIR" --python 3.12
    echo "[OK] Virtual environment created."
else
    echo "[OK] Virtual environment found at $VENV_DIR."
fi

# Ensure standard virtualenvwrapper path symlink exists for VS Code discovery
ln -sfn "$VENV_DIR" "$HOME/.virtualenvs/recommender-sys" 2>/dev/null || true
echo ""

# -----------------------------------------------------------------------------
# Step 3: Install / Update dependencies from requirements.txt
# -----------------------------------------------------------------------------
echo "[3/5] Installing and updating dependencies from requirements.txt..."

if [ -f "$SCRIPT_DIR/requirements.txt" ]; then
    echo "[*] Syncing requirements from requirements.txt..."
    uv pip install --python "$VENV_DIR" -r "$SCRIPT_DIR/requirements.txt" "tensorflow[and-cuda]"
    echo "[OK] Dependencies from requirements.txt installed and updated successfully."
else
    echo "[WARNING] requirements.txt not found! Installing default GPU requirements..."
    uv pip install --python "$VENV_DIR" "tensorflow[and-cuda]==2.21.0" numpy pandas scipy ipykernel ipython notebook jinja2 matplotlib
fi
echo ""

# -----------------------------------------------------------------------------
# Step 4: Configure CUDA libraries and Register Jupyter kernel
# -----------------------------------------------------------------------------
echo "[4/5] Configuring CUDA GPU libraries and Jupyter kernel..."

# Link NVIDIA CUDA libraries for dynamic loading in WSL
if [ -d "/usr/lib/wsl/lib" ]; then
    echo "/usr/lib/wsl/lib" > /etc/ld.so.conf.d/wsl.conf 2>/dev/null || true
    "$VENV_DIR/bin/python" -c "
import os, glob, site
with open('/etc/ld.so.conf.d/nvidia.conf', 'w') as f:
    for p in site.getsitepackages():
        for lib in glob.glob(os.path.join(p, 'nvidia', '*', 'lib')):
            f.write(lib + '\n')
" 2>/dev/null || true
    ldconfig 2>/dev/null || true
fi

# Register Jupyter kernelspec
"$VENV_DIR/bin/python" -m ipykernel install --prefix /usr/local --name recommender-sys-gpu --display-name "Python 3.12 (WSL GPU - RTX 5080)" >/dev/null 2>&1 || \
"$VENV_DIR/bin/python" -m ipykernel install --user --name recommender-sys-gpu --display-name "Python 3.12 (WSL GPU - RTX 5080)" >/dev/null 2>&1 || true

# Update .vscode/settings.json
mkdir -p "$SCRIPT_DIR/.vscode"
cat << EOF > "$SCRIPT_DIR/.vscode/settings.json"
{
  "python.defaultInterpreterPath": "$VENV_DIR/bin/python",
  "jupyter.defaultKernel": "recommender-sys-gpu",
  "python.terminal.activateEnvironment": true,
  "jupyter.notebookFileRoot": "\${workspaceFolder}"
}
EOF

echo "[OK] Jupyter kernel 'recommender-sys-gpu' registered and .vscode/settings.json configured."
echo ""

# -----------------------------------------------------------------------------
# Step 5: Verification & Launch
# -----------------------------------------------------------------------------
echo "[5/5] Verifying GPU acceleration..."
export TF_CPP_MIN_LOG_LEVEL=2
"$VENV_DIR/bin/python" -c "
import tensorflow as tf
gpus = tf.config.list_physical_devices('GPU')
print(f'    - TensorFlow: {tf.__version__}')
if gpus:
    print(f'[OK] GPU acceleration active: {len(gpus)} device(s) found:')
    for g in gpus:
        print(f'     -> {g.name}')
else:
    print('[WARNING] No GPU device found by TensorFlow.')
"
echo ""

if command -v code &>/dev/null; then
    echo "[*] Opening workspace in Visual Studio Code..."
    code "$SCRIPT_DIR" "$SCRIPT_DIR/trainingAndTesting.ipynb"
    echo "[OK] VS Code opened."
else
    echo "[INFO] VS Code CLI not in path. Open $SCRIPT_DIR in VS Code manually."
fi

echo ""
echo "Setup complete!"
