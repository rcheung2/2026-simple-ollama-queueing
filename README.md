# 2026-simple-ollama-queueing
Simple ollama prompt queueing script(s). These were originally made so I could queue up a bunch of prompts and run them overnight on an old laptop running Ubuntu that could 20 minutes per prompt in certain cases. Posted here for personal reference. Currently I find it to be a fun toy to play with and have not yet found a practical use for it because of the long lead time without substantially better (and possibly worse) output than frontier models provided through the cloud.

Full disclosure: When writing the Bash file itself, there was some AI assistance (more specifically, Microsoft Copilot) and online searching done during this process because I was coming from Python and unfamiliar with Bash scripts. There may have been some asking it to convert pseudocode/Python into Bash, looked at code references, editing outputs manually, or some combination of these.
- At this point I might have enough reference code to write my own scripts within this project, so some extensions added later on may no longer need AI assistance. Trying to edit them myself would be a good exercise in learning Bash scripts and thinking about the overall path a prompt will take through the system.

It does currently lack certain features, such as:
- Allowing for context to carry over between prompts (relevant for those trying to work with complex tasks within a small context window)
- Recursive prompting with putting outputs back into itself (either reviewing its own output or continuing where it left off before, continuously)
- Allowing more descriptive file names outside of the output1, output2 and prompt1, prompt2 convention.

# General Use Instructions (for the main Bash script)

1. Have an operating system, Ollama, and a model installed. The following can provide a similar experience to my old laptop:
  - Install Ubuntu Linux (or something else that supports both Ollama and Bash scripts)
  - Install Ollama using the instructions on the website https://ollama.com/download/linux by putting the command under "Install" into a terminal.
  - Install the gemma4 model. (you can use any model you want as long as you change the model name within "ollama queue script.sh" within the bash script's "ollama_output" function, below the comment saying "this is where the model output goes".
  - Make sure python3 is installed so that the line calling ollama_cleanup.py will work without returning an error.
2. Preparing the prompt txt files:
-   Create a folder called "user-prompts" in the same directory as "(main) ollama queue script.sh" and "ollama_cleanup.py".
-   Add your prompt files to it. Name them "prompt1.txt", "prompt2.txt", and so on for as many prompts as needed.

Note: a folder named "output" should automatically appear in the same directory as "user-prompts" when the script is run, but you can create it manually if preferred.

3. Run the script: Open a terminal (using your preferred shortcut) and run "ollama queue script.sh" using your preferred method (typing the script's location out, clicking and dragging it onto the terminal, etc.)
4. Just wait for it to run, and terminate it by clicking the terminal and pressing Ctrl+C when you are finished.

# Other planned scripts

TBD
