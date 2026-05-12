#!/bin/bash

PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"

if [[ -z $1 ]]

then 

echo "Please provide an element as an argument."

else

if [[ $1 =~ ^[0-9]+$ ]]

then 

CONDITION="atomic_number = $1"

else 

CONDITION="symbol ='$1' OR name = '$1'"

fi

DATA=$($PSQL "select e.atomic_number, e.symbol, e.name, t.type, p.atomic_mass, p.melting_point_celsius, p.boiling_point_celsius from elements e join properties p on e.atomic_number = p.atomic_number join types t on p.type_id = t.type_id where e.$CONDITION")

if [[ -z $DATA ]]

then

echo "I could not find that element in the database."

else

echo "$DATA" | while IFS="|" read AN SYMBOL NAME TYPE MASS MELT BOIL

do

echo "The element with atomic number $AN is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."

done

fi

fi

