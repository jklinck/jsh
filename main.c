#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>
#include <string.h>
#include "commands.h"

int main(int arg, char *argv[]){

    printf("\n\n\n");
    printf("      #############         ############         #            #\n");
    printf("            #              #                     #            #\n");
    printf("            #              #                     #            #\n");
    printf("            #              #                     #            #\n");
    printf("            #              #                     #            #\n");
    printf("            #               ############         ##############\n");
    printf("            #                           #        #            #\n");
    printf("     #      #                           #        #            #\n");
    printf("     #      #                           #        #            #\n");
    printf("     #      #                           #        #            #\n");
    printf("      #####                 ############         #            #\n\n\n");

    while(1){   
        // for getline
        char *line = NULL; 
        size_t linecap = 0;
        ssize_t userInput;
        
        // for collecting tokens generated from getline
        char *token;
        char *allTokens[11] = {0};
        int i = 0; // to create a stopping point for allTokens

        char s[100];
        printf("jsh ~ %% ");
        userInput = getline(&line, &linecap, stdin);
        if(userInput == -1){
            free(line);
            break;
        }
        char *backup = line;
        // this clears line, that's why we need backup
        token = strsep(&line, " \n"); 

        while(token != NULL){
            if(token[0] != '\0' && i < 10){
                allTokens[i] = token;
                i++;
            }
            if(token[0] == '\0'){
                allTokens[i] = NULL;
            }
            token = strsep(&line, " \n");
        }

        if(allTokens[0] == NULL){
            free(backup);
            continue;
        }

        int input = command(allTokens);
        if(input == 2){
            chdir(allTokens[1]);
        }
        free(backup);
        if(input == 1){
            break;
        }
    } // end while loop and exit program

    return 0;
}


