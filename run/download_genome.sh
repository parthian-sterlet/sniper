#!/bin/bash

set -e # 

# download human genome of hg38 release from ensembl ftp
FILE_URL="https://ftp.ebi.ac.uk/pub/databases/gencode/Gencode_human/release_50/GRCh38.p14.genome.fa.gz"
DEST_DIR="../genomes/hg38/"
DEST_FILE="$DEST_DIR/GRCh38.p14.genome.fa.gz"
wget -c --tries=3 -O "$DEST_FILE" "$FILE_URL"
tar -xzf "$DEST_FILE" -C "$DEST_DIR"

# remove scaffolds
cd genomes
cd hg38
rm M*f.a
rm G*f.a
rm K*f.a
rm J*f.a

cd ..
cd ..
