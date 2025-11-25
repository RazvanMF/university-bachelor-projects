#!/bin/bash
echo "Compiling the program..."
cd scripts
sh ./linuxcompiler.sh
if test -f testforlinux.out; then
	echo "Compile process successful. Opening the program and running Coverage..."
	./testforlinux.out < inputforlinux.txt
	sh ./linuxcoverage.sh
	cd coverage
	firefox "index.html"
	echo "Coverage complete. Deleting files..."
	cd ..
	sh ./linuxdelete.sh
	echo "Operation complete."
fi
