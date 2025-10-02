#!/bin/bash

# Check if the correct number of arguments is provided
if [ "$#" -ne 1 ]; then
    echo "Usage: $0 <env_name>"
    exit 1
fi

# Assign the argument to a variable
env_name=$1

# Define the folder for virtual environments
envs_folder=".envs"

# Create the virtual environment
python -m venv "${envs_folder}/${env_name}"
if [ $? -ne 0 ]; then
    echo "Failed to create virtual environment."
    exit 1
fi

# Activate the virtual environment
source "${envs_folder}/${env_name}/bin/activate"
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