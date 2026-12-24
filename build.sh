#!/bin/bash

set -e

ONELINER_VERSION="v1"
ARCH="x86-64"
BUILD_NAME_GCC_LINKED="oneliner-$ONELINER_VERSION-gcc-linked-$ARCH"
BUILD_NAME_GCC_STATIC="oneliner-$ONELINER_VERSION-gcc-static-$ARCH"

BUILD_NAME_MUSL_GCC_LINKED="oneliner-$ONELINER_VERSION-musl-linked-$ARCH"
BUILD_NAME_MUSL_GCC_STATIC="oneliner-$ONELINER_VERSION-musl-static-$ARCH"

build_gcc() {
        gcc -c src/tokenizer.c
        gcc -c main.c
        gcc main.o tokenizer.o -o $BUILD_NAME_GCC_LINKED
        gcc main.c tokenizer.o -static -o $BUILD_NAME_GCC_STATIC
}

build_musl() {
        musl-gcc -c src/tokenizer.c
        musl-gcc -c main.c
        musl-gcc main.o tokenizer.o -o $BUILD_NAME_MUSL_GCC_LINKED
        musl-gcc main.o tokenizer.o -static -o $BUILD_NAME_MUSL_GCC_STATIC
}

case "$1" in
	"gcc-linked+static")
        build_gcc
	;;
	"musl-linked+static")
        build_musl
	;;
        "all")
        build_gcc
        build_musl
        ;;
        *)
        echo "where parameter?"
        ;;
esac
