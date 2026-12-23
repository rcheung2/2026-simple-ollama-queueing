# 2026-simple-ollama-queueing
This was an archived project from August 2026, and was originally stored on a USB drive. Images of Properties windows were added for historical accuracy under archive-time-notes.

The project consists of simple Ollama prompt queueing script(s). They were originally made so I could queue up a bunch of prompts and run them overnight on an old laptop running Ubuntu that could 20 minutes per prompt in certain cases and are posted here for personal reference. By default, it can be a fun toy to play with occasionally, but the hardware limits used in this project (e.g. 16GB RAM, CPU only) can lead to a long lead time compared with frontier models provided through the cloud without providing substantially better outputs.
- There could still be benefits in situations where privacy or offline access is needed for sensitive data, or if cloud model prices increase substantially and no longer provide free plans.
- Having a local model also means that a cloud provider can't change the model without your knowledge, so the experience can be more consistent.
- In cases where smaller models provide good enough output for the use case, using a significantly larger model may be inefficient.

Full disclosure: When writing the Bash file itself, there was some AI assistance (more specifically, Microsoft Copilot) and online searching done during this process because I was coming from Python and unfamiliar with Bash scripts. There may have been some asking it to convert pseudocode/Python into Bash, looked at code references, editing outputs manually, or some combination of these.
- At this point I might have enough reference code to write my own scripts within this project, so some extensions added later on may no longer need AI assistance. Editing them myself would be a good exercise in learning Bash scripts and thinking about the overall path a prompt will take through the system.

It does currently lack certain features, such as:
- Allowing for context to carry over between prompts (relevant for those trying to work with complex tasks within a small context window)
- Recursive prompting with putting outputs back into itself (either reviewing its own output or continuing where it left off before, continuously)
- Allowing more descriptive file names outside of the output1, output2 and prompt1, prompt2 convention.

# General Use Instructions (for the main Bash script)

Note: You may not encounter this issue because it did not show up during testing, but just in case you need it, you can run the following in a terminal to mark the script as executable before running it. (replace "placeholder.sh" with the actual script you plan to use.)

```chmod u+x "placeholder.sh"```

1. Have an operating system, Ollama, and a model installed. The following can provide a similar experience to my old laptop:
  - Install Ubuntu Linux (or something else that supports both Ollama and Bash scripts)
  - Install Ollama using the instructions on the website https://ollama.com/download/linux by putting the command under "Install" into a terminal.
  - Install the gemma4 model. (you can use any model you want as long as you change the model name within "ollama queue script.sh" within the bash script's "ollama_output" function, below the comment saying "this is where the model output goes".
  - Make sure python3 is installed so that the line calling ollama_cleanup.py will work without returning an error. (Ubuntu likely comes with it installed by default. You can test it by typing into a terminal.)

This Bash script can be used to do the entirety of Step 1 all at once. (it also exists as "install and check python.sh" in this repository.) At the time of writing (2026), it was tested and working. (note: you will need to provide the root password for it to work)

```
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

```

After saving it as a file or downloading it, you can run it by opening a terminal (using your preferred shortcut) and running the script within it using your preferred method. (typing the script's location out, clicking and dragging it onto the terminal, etc.)

After running the above code block, force close the terminal using your preferred method. From my testing, it will likely be stuck in Python where pressing Ctrl+C will not work and just repeatedly return "KeyboardInterrupt" instead.

If a dialog box showed up saying your computer needs to restart to finish installing updates, feel free to do that before moving on to Step 2.

2. Preparing the prompt txt files:
-   Create a folder called "user-prompts" in the same directory as "(main) ollama queue script.sh" and "ollama_cleanup.py".
-   Add your prompt files to it. Name them "prompt1.txt", "prompt2.txt", and so on for as many prompts as needed.

Note: a folder named "output" will automatically appear in the same directory as "user-prompts" when the script is run, but you can create it manually if preferred.

3. Run the script: Open another terminal and run "ollama queue script.sh", the same way it was done in Step 1.
4. Just wait for it to run, and terminate it by clicking the terminal and holding down Ctrl+C for a bit when you are finished. (you will need to either press Ctrl+C quickly multiple times quckly or hold it down to avoid looping the script again.)

# Fixing the context window issue in CPU-only mode

Update: I experienced a problem with having truncated outputs with long context windows, but there is a fix for that which I found from a Google AI Overview after trying a few searches.

Run ```sudo systemctl edit ollama```

Add the following
```
[Service]
Environment="OLLAMA_CONTEXT_LENGTH=65536"
```

Then restart the Ubuntu computer and it should have updated. In my testing, with a simple prompt asking for a long story, it was able to get over 4000 words, including the thinking section. It would normally get truncated before then if it had the original context window of 4096.

You can test it with ```ollama ps``` in a separate terminal while running the model. It should show the new context window that you set for it in there.

# Other planned scripts

TBD
