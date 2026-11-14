#include <stdio.h>
#include <string.h>
#include <stdlib.h>
#include <unistd.h>
#include "shell.h"
#include "builtins.h"

#define MAX_CMD 1024

void afficher_prompt(void) {
    printf("mini-shell> ");
    fflush(stdout);
}

int lire_et_executer_commande(void) {
    char commande[MAX_CMD];
    if (!fgets(commande, MAX_CMD, stdin)) {
        return 0;
    }

    char *fin = strchr(commande, '\n');
    if (fin) {
        *fin = '\0';
    } else {
        int c = getchar();
        if (c != '\n' && c != EOF) {
            do { c = getchar(); } while (c != '\n' && c != EOF);
            fprintf(stderr, "Commande trop longue (1023 caractères maximum).\n");
            return 1;
        }
    }

    if (commande[0] == '\0') return 1;

    if (strcmp(commande, "exit") == 0) {
        printf("Au revoir !\n");
        exit(0);
    } else if (est_commande_builtin(commande)) {
        executer_builtin(commande);
    } else {
        system(commande); // Exécute commande externe
    }
    return 1;
}
