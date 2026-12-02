# jsh - a mini unix shell

The shell used in Mac computers is zsh (z shell) and linux systems use bash (Born again shell). I decided to name this shell after myself as my first name is Joe, so it is aptly named jsh (Joe shell).

# Functionalities
This is a mini unix shell where you can run these builtin commands:
    `cd`: to move from directory to another
    `pwd`: to view the filepath to your current directory
    `exit`: to exit the shell and return the original shell

All non built-in commands such as `ls`, `clear`, `grep`, `mkdir`, etc. can be run via a child process being created with fork() in commands.c and then an execvp() call after that to run the command from user input. 

# Dependencies
This project is equipped with a Makefile which compiles for x86_64 architecture. The project will run on Mac computers with a M1, M2 or M3 chip, but for M4 or higher you will need to install Rosetta first. 

# Running the project
To run the project you only need to run `make run`. This command will delete the previous executables, generate a new executable and run it.

If you prefer to run everything manually you can delete the previous executable with `make clean`, run `make main` to recompile main and run `./main` to run the project.

To generate assembly code run `make asm`. 
