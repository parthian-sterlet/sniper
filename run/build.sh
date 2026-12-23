#!/bin/bash

set -e # 

# unpacking the binary file of motifs 
cd ../examples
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

# download human genome of hg38 release from ensembl ftp
FILE_URL="https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_50/GRCh38.p14.genome.fa.gz"
DEST_DIR="../genomes/hg38/"
DEST_FILE="$DEST_DIR/GRCh38.p14.genome.fa.gz"
wget -c --tries=3 -O "$DEST_FILE" "$FILE_URL"
tar -xzf "$DEST_FILE" -C "$DEST_DIR"

# remove scaffolds
cd ../genomes/hg38/
rm M*f.a
rm G*f.a
rm K*f.a
rm J*f.a

cd ..
cd ..
