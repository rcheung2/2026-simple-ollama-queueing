#!/usr/bin/env bash

# install ollama
curl -fsSL https://ollama.com/install.sh | sh

# install the gemma4 model
ollama pull gemma4

# test python3. After confirming that Python runs, close the terminal manually.
python3
