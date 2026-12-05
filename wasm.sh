#!/bin/sh

iname=./mix32.wat
oname=./mix32.wasm

wat2wasm \
	"${iname}" \
	-o "${oname}" \
	--enable-function-references \
	--enable-extended-const \
	--enable-tail-call \
	--enable-relaxed-simd || exec sh -c '
		echo unable to compile.
		exit 1
	'

ls -l "${oname}"
