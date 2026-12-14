# 2026-simple-ollama-queueing
Simple ollama prompt queueing scripts. These were originally made so I could queue up a bunch of prompts and run them overnight on an old laptop running Ubuntu that could 20 minutes per prompt in certain cases. Posted here for personal reference.

Full disclosure: When writing the Bash file itself, there was some AI assistance (more specifically, Microsoft Copilot) and online searching done during this process because I was coming from Python and unfamiliar with Bash scripts. There may have been some asking it to convert pseudocode/Python into Bash, looked at code references, editing outputs manually, or some combination of these.

It does lack certain features, such as recursive prompting with putting outputs back into itself and allowing more descriptive file names outside of the output1, output2 and prompt1, prompt2 convention.

# General Use Instructions

1. Preparing the prompt txt files: Create a folder called "user-prompts" in the same directory as "ollama queue script.sh" and "ollama_cleanup.py".
2. 
