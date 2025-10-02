#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    # Example usage: sagemaker_pipelines 3.10
    echo "Usage: $0 <env_name> <python_version>"
    exit 1
fi

# Assign the arguments to variables
env_name=$1
python_version=$2

# Create the Conda environment
conda create -y python=${python_version} --name ${env_name}
if [ $? -ne 0 ]; then
    echo "Failed to create Conda environment."
    exit 1
fi

# Initialize Conda for the current shell if not already initialized
if ! grep -q "conda initialize" ~/.bashrc && ! grep -q "conda initialize" ~/.zshrc; then
    echo "Running 'conda init' to initialize the shell for Conda."
    conda init
    echo "Please restart your shell or source your shell configuration file to complete the initialization."
    exit 1
fi

# Source Conda to make sure the 'conda' command works in this script
eval "$(conda shell.bash hook)" || eval "$(conda shell.zsh hook)"
if [ $? -ne 0 ]; then
    echo "Failed to load Conda shell integration."
    exit 1
fi

# Activate the Conda environment
conda activate ${env_name}
if [ $? -ne 0 ]; then
    echo "Failed to activate Conda environment."
    exit 1
fi

# Upgrade pip and install ipykernel in the environment
python -m pip install --upgrade pip
python -m pip install ipykernel
if [ $? -ne 0 ]; then
    echo "Failed to install ipykernel."
    exit 1
fi

# Register the Jupyter kernel with the environment name
python -m ipykernel install --user --name="${env_name}" --display-name "Python (${env_name})"
if [ $? -ne 0 ]; then
    echo "Failed to install Jupyter kernel."
    exit 1
fi

echo "Conda environment and Jupyter kernel setup complete."
echo "Conda environment name: ${env_name}"
echo "Jupyter kernel name: Python (${env_name})"
