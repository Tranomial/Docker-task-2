#!/bin/bash

counter=1

first_names=(Ali Naglaa Omar Momen Radwa Naser Farida Ahmed Nada Ismael Eyad Tamer Jana Habiba)
middle_names=(Mohamed Ali Omar Gasser Amgad Eyad Essmat Bakr Hany Wael Amr Medhat Ziad Farouk)
assignments=(Linux Docker IoT "Embedded (RIP embedded track)" PR)

while (true) do :
    name="${first_names[RANDOM % ${#first_names[@]}]} ${middle_names[RANDOM % ${#middle_names[@]}]}"
    id=$(((2022 + RANDOM % 4) * 10000000 + (RANDOM * 100 % 10000000) + (RANDOM % 100)))
    assignment=${assignments[RANDOM % ${#assignments[@]}]}

    file=shared/submissions/"submission_$counter.txt"

    echo "student_name=$name" > $file
    echo "student_id=$id" >> $file
    echo "assignment=$assignment" >> $file

    ((counter+=1))

    sleep "$GENERATION_INTERVAL"
    done
