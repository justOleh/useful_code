#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 2 ]; then
    # example usage: sagemaker_pipelines 3.10
    echo "Usage: $0 <env_name> <python_version>"
    exit 1
fi

# Assign the argument to a variable
env_name=$1
python_version=$2

# Define the folder for virtual environments
envs_folder=".envs"

# Create the conda environment
conda create python=${python_version} --prefix ${envs_folder}/${env_name}
if [ $? -ne 0 ]; then
    echo "Failed to create virtual environment."
    exit 1
fi

# Initialize conda
conda init zsh
if [ $? -ne 0 ]; then
    echo "Failed to initialize conda."
    exit 1
fi

# Activate the virtual environment
conda activate ${env_name}
if [ $? -ne 0 ]; then
    echo "Failed to activate virtual environment."
    exit 1
fi

# Install ipykernel in the virtual environment
python -m pip install --upgrade pip
python -m pip install ipykernel
if [ $? -ne 0 ]; then
    echo "Failed to install ipykernel."
    exit 1
fi

# Install the Jupyter kernel
python3 -m ipykernel install --user --name="${env_name}"
if [ $? -ne 0 ]; then
    echo "Failed to install Jupyter kernel."
    exit 1
fi

echo "Virtual environment and Jupyter kernel setup complete."
echo "Virtual environment: ${envs_folder}/${env_name}"
echo "Jupyter kernel name: ${env_name}"
