#!/bin/bash
# Vérifie que terraform destroy a été fait (les fichiers n'existent plus)
[ ! -f ~/terraform-lab/hello.txt ] && [ ! -f ~/terraform-lab/output.txt ]
