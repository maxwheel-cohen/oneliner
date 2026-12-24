#!/bin/bash

gcc -c src/tokenizer.c
gcc -c main.c

gcc main.o tokenizer.o -o main
