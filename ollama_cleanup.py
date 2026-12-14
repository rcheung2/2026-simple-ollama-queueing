
import os

'''

# the old change directory command

# changes to the current directory
current_path = os.path.dirname(os.path.abspath(__file__))
os.chdir(current_path)

# print(current_path) # used for testing purposes

'''

# taken from stackoverflow https://stackoverflow.com/questions/65452704/call-python-script-with-filename-argument-when-using-bash-script
import argparse

parser = argparse.ArgumentParser(description='This inputs the .txt file')
parser.add_argument('filename', type=str, help='.txt filename')

args = parser.parse_args()
file_to_clear = args.filename
print(file_to_clear)

# function to clear the special characters from ollama outputs, which showed up like this in my testing

def clear_spec_from(file_name):
    file_input = open(file_name, mode = "r", encoding = "utf-8")
    line_list = file_input.readlines()
    file_input.close()

    file_output = open(file_name, mode = "w", encoding = "utf-8")
    for i in range(len(line_list)):
        # for each line, go through this process
        line_list[i] = line_list[i].split(" ")
        for word in line_list[i]:
            if not "" in word:
                print(word, end = " ", file = file_output)
    file_output.close()

# function to move the "thinking" part to a separate file

def move_thinking_part(file_name):

    mod_file = open(file_name, mode = 'r', encoding = 'utf-8')

    readlines = mod_file.readlines()

    mod_file.close()

    mod_file = open(file_name, mode = 'w', encoding = 'utf-8')

    print_next_line = True

    print(file = mod_file)


    # set up the output file name
    output_file_name = os.path.splitext(file_name)[0] + "_thinking.txt"
    
    think_file = open(output_file_name, mode = 'a', encoding = 'utf-8')

    # move the thinking to the other file

    for line in readlines:
        if line.strip() == "Thinking...":
            print_next_line = False

        if print_next_line:
            if line.strip() == "":
                pass
            else:
                print(line.strip(), file = mod_file, end = "\n\n")
        else:
            if line.strip() == "":
                pass
            else:
                print(line.strip(), file = think_file, end = "\n\n")
                
        if line.strip() == "...done thinking.":
            print_next_line = True

    mod_file.close()
    think_file.close()

# clear output1.txt

clear_spec_from(file_to_clear)

move_thinking_part(file_to_clear) # may not be necessary for some models
