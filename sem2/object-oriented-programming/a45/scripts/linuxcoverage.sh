#!/bin/bash

cd ..
cp testforlinux.* ./scripts
rm testforlinux.*
cd scripts
lcov -c -d . -o coverage.info
lcov -r coverage.info "/usr*" -o coverage.info
genhtml coverage.info -o coverage
echo "Coverage operation performed successfully."
