#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>
#include <string.h>
#include "commands.h"

int command(char **args){
    if(strcmp(args[0], "cd") == 0){
            return 2;
    }
    if(strcmp(args[0], "exit") == 0){
        return 1;
    }
    if(strcmp(args[0], "pwd") == 0){
        char s[100];
        printf("%s\n", getcwd(s, 100));
        return 0;
    }
    
    // ceate a new process
    pid_t id = fork();
    if(id == 0){
        // replace fored process with new command from user input
        execvp(args[0], args);
        perror(args[0]);
    }
    else if(id > 0){
        wait(NULL);
    }
    else{
        perror("fork");
    }
    
    return 0;
}