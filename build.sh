#!/bin/bash

gcc -c main.c
gcc -c src/tokenizer.c

gcc main.o tokenizer.o -o oneliner
