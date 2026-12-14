# 2026-simple-ollama-queueing
Simple ollama prompt queueing script(s). These were originally made so I could queue up a bunch of prompts and run them overnight on an old laptop running Ubuntu that could 20 minutes per prompt in certain cases. Posted here for personal reference. Currently I find it to be a fun toy to play with and have not yet found a practical use for it because of the long lead time without substantially better (and possibly worse) output than frontier models provided through the cloud.

Full disclosure: When writing the Bash file itself, there was some AI assistance (more specifically, Microsoft Copilot) and online searching done during this process because I was coming from Python and unfamiliar with Bash scripts. There may have been some asking it to convert pseudocode/Python into Bash, looked at code references, editing outputs manually, or some combination of these.
- At this point I might have enough reference code to write my own scripts within this project, so some extensions added later on may no longer need AI assistance.

It does currently lack certain features, such as:
- Allowing for context to carry over between prompts (relevant for those trying to work with complex tasks within a small context window)
- Recursive prompting with putting outputs back into itself (either reviewing its own output or continuing where it left off before, continuously)
- Allowing more descriptive file names outside of the output1, output2 and prompt1, prompt2 convention.

# General Use Instructions (for the main Bash script)

1. Preparing the installation: For a similar experience to my old laptop, install Ubuntu Linux (or something similar enough), install Ollama using instructions on the website, and install the gemma4 model. (you can use any model you want as long as you change the model name within "ollama queue script.sh" within an early code block.
2. Preparing the prompt txt files: Create a folder called "user-prompts" in the same directory as "(main) ollama queue script.sh" and "ollama_cleanup.py".
3. Prepare the output folder (may be optional): the "output" folder may automatically appear in the same directory as "user-prompts" when the script is run, but if it does not it may need to be manually created.
4. Run the script: Open a terminal (using your preferred shortcut) and run "ollama queue script.sh" using your preferred method (typing the location out, clicking and dragging it onto the terminal, etc.)
5. Just wait for it to run, and terminate it by clicking the terminal and pressing Ctrl+C when you are finished.

# Other planned scripts

TBD
