#!/bin/bash

set -e # 

# unpacking the binary file of motifs 
cd examples
cat h14core_hs1594.binary.tar.gz > h14core_hs1594.binary.tar.gz
tar -xvzf h14core_hs1594.binary.tar.gz

# source code compiling
cd ../src
g++ -o sniperr.exe sniperr.cpp
g++ -o fasta_muliplefiles.exe fasta_muliplefiles.cpp
g++ -o fasta_to_plain0.exe fasta_to_plain0.cpp
chmod a+x sniperr.exe
chmod a+x fasta_muliplefiles.exe
chmod a+x fasta_to_plain0.exe
cd ..
