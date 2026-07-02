#!/bin/bash
#Shell script to interact with periodic table database
PSQL="psql --username=freecodecamp --dbname=periodic_table -t --no-align -c"


if [[ -z $1 ]]
  then
    echo -e "Please provide an element as an argument."
  else
    #if input is a number
    if [[ $1 =~ ^[0-9]*$ ]]
      then 
        RESULT=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE atomic_number = $1")
    #if input is a symbol
    elif [[ $1 =~ ^[a-zA-Z]{1,2}$ ]]
      then
        RESULT=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE symbol= '$1'")
    elif [[ $1 =~ ^[a-zA-Z]{3,}$ ]]
      then
        RESULT=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, type FROM elements INNER JOIN properties USING(atomic_number) INNER JOIN types USING(type_id) WHERE name= '$1'")
    fi
    
    if [[ -z $RESULT ]]
      then
        echo -e "I could not find that element in the database."
      else
        IFS="|"
        read -a RESULTS <<< $RESULT
        echo -e "The element with atomic number ${RESULTS[0]} is ${RESULTS[1]} (${RESULTS[2]}). It's a ${RESULTS[6]}, with a mass of ${RESULTS[3]} amu. ${RESULTS[1]} has a melting point of ${RESULTS[4]} celsius and a boiling point of ${RESULTS[5]} celsius."
    fi
fi