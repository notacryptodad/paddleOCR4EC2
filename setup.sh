#!/bin/bash
set -e

echo "Installing prerequisites..."
apt update
apt install -y python3.12-venv

echo "Switching to ssm-user for installation..."
su - ssm-user -s /bin/bash << 'USEREOF'
set -e

echo "Creating virtual environment..."
python3 -m venv ~/paddleocr-env

echo "Activating virtual environment..."
. ~/paddleocr-env/bin/activate

echo "Installing PaddlePaddle GPU..."
pip install paddlepaddle-gpu==3.2.2 -i https://www.paddlepaddle.org.cn/packages/stable/cu130/

echo "Installing PaddleOCR..."
pip install "paddleocr[all]"

echo "Installing safetensors with paddle framework support..."
pip uninstall -y safetensors
python -m pip install https://paddle-whl.bj.bcebos.com/nightly/cu126/safetensors/safetensors-0.6.2.dev0-cp38-abi3-linux_x86_64.whl

echo "Setting up CUDA library path..."
echo 'export LD_LIBRARY_PATH=$HOME/paddleocr-env/lib/python3.12/site-packages/nvidia/cu13/lib:$LD_LIBRARY_PATH' >> ~/.bashrc
echo '. ~/paddleocr-env/bin/activate' >> ~/.bashrc

echo "Setup complete! Run '. ~/.bashrc' to activate."
USEREOF
