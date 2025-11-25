#!/bin/bash

cd ..
g++ --coverage -g *.cpp -o testforlinux.out
cp testforlinux.* ./scripts
rm testforlinux.*
cd scripts
echo "All .cpp files have been compiled succesfully into testforlinux.out"
