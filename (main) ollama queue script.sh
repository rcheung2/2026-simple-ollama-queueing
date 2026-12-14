#!/usr/bin/env bash
cd "$(dirname "$0")"

# ====== basic functions ======

ollama_output() {
    local prompt_file="$1"
    local output_file="$2"

    echo "prompt source: $prompt_file"
    echo "output target: $output_file"
	
	# this is where the model output code goes

	ollama run gemma4 < "$prompt_file" > "$output_file"
	
	# this is the cleanup file that removes special characters and moves thinking into a separate file
	
	python3 "ollama_cleanup.py" "$output_file"

}

concat_txt() {
	# the target will be the first parameter
	# all other files will be going into it
	
    local target="$1"
    shift   # remove first argument so "$@" is now all sources

    # Ensure target exists
    : > "$target"  # creates an empty file, or empties the existing file

    for file in "$@"; do
        cat "$file" >> "$target"
    done
}

# ====== finding the run folder ======

# finds the next available run folder in the output folder
next_run_folder() {
    local n=1
    while [[ -d "output/run$n" ]]; do
        n=$((n+1))
    done
    echo "output/run$n"
}

RUN_FOLDER=$(next_run_folder)
mkdir -p "$RUN_FOLDER"

echo "Starting new run in: $RUN_FOLDER"

###############################################
# 4. Count prompt files in user-prompts/
###############################################

PROMPT_DIR="user-prompts"
PROMPTS=( "$PROMPT_DIR"/prompt*.txt )

NUM_PROMPTS=${#PROMPTS[@]}

echo "Detected $NUM_PROMPTS prompt file(s)."


###############################################
# 5. Create output structure
###############################################

if [[ $NUM_PROMPTS -eq 1 ]]; then
    # Single prompt → simple output folder
    mkdir -p "$RUN_FOLDER/output"
else
    # Multiple prompts → layered output folders
    for ((i=1; i<=NUM_PROMPTS; i++)); do
        mkdir -p "$RUN_FOLDER/output$i"
    done
fi


###############################################
# 6. Main pipeline loop (infinite)
###############################################

iteration=1

while true; do
    echo "=== Iteration $iteration ==="

    if [[ $NUM_PROMPTS -eq 1 ]]; then
        ###############################################
        # Single prompt case
        ###############################################

        assembled_prompt="$RUN_FOLDER/prompt-$iteration.txt"
        concat_txt "$assembled_prompt" "${PROMPTS[0]}"

        output_file="$RUN_FOLDER/output/output$iteration.txt"
        ollama_output "$assembled_prompt" "$output_file"

    else
        ###############################################
        # Multi-prompt layered case
        ###############################################

        for ((p=1; p<=NUM_PROMPTS; p++)); do
            assembled_prompt="$RUN_FOLDER/prompt${p}-${iteration}.txt"
            concat_txt "$assembled_prompt" "$PROMPT_DIR/prompt$p.txt"

            output_file="$RUN_FOLDER/output$p/output${p}-${iteration}.txt"
            ollama_output "$assembled_prompt" "$output_file"
        done
    fi

    iteration=$((iteration+1))
done
