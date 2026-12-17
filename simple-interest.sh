#!/bin/bash

# Calculatrice d'intérêt simple : Intérêt = (P * r * t) / 100

echo "Entrez le capital initial (P) :"
read p

echo "Entrez le taux d'intérêt annuel en % (r) :"
read r

echo "Entrez la durée en années (t) :"
read t

interet=$(echo "scale=2; ($p * $r * $t) / 100" | bc)
montant_total=$(echo "scale=2; $p + $interet" | bc)

echo "Intérêt simple : $interet"
echo "Montant total : $montant_total"
