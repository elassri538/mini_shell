#include <stdio.h>
#include "shell.h"

int main(void) {
    printf("Welcome to the mini shell! Tapez 'exit' pour quitter.\n");

    while (1) {
        afficher_prompt();
        if (!lire_et_executer_commande()) break;
    }

    return 0;
}
