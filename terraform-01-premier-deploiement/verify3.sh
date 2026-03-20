#!/bin/bash
# Vérifie que variables.tf et outputs.tf existent et que output.txt a été créé
[ -f ~/terraform-lab/variables.tf ] && [ -f ~/terraform-lab/outputs.tf ] && [ -f ~/terraform-lab/output.txt ]
