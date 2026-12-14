#!/usr/bin/env bash

# get everything up to date. modified from source: https://askubuntu.com/questions/733434/one-single-command-to-update-everything-in-ubuntu
sudo apt update -y && sudo apt upgrade -y && sudo apt full-upgrade -y && sudo apt autoremove -y && sudo apt clean -y && sudo apt autoclean -y

# install curl (it may not be there by default)
sudo apt install curl -y

# install ollama
curl -fsSL https://ollama.com/install.sh | sh

# install the gemma4 model
ollama pull gemma4

# test python3. After confirming that Python runs, close the terminal manually.
python3
