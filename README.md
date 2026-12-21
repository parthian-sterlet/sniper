# SNiPER
Detection of single nucleotide polymorphisms (SNPs) associated with switches in transcription factor binding site motifs by the motif's Expected Recognition rate. 

# Description
A SNP for a genomic position define two alleles defined by two distinct nucleotides, a reference and alternative ones. The SNiPER tool takes an input list of SNPs and defines among them so called switches. A switch implies that there are two motifs of transcription factor binding sites mutually exclusively predicted in two alleles. i.e. the prediction of one motif arises/fades for the reference/alternative alleles, and another motifs is predicted conversely.

# Requirements
The source code is written in C++ language. To compile execubables from the source code you need:

* In Linux system, C++ compiler, e.g. [GCC](https://gcc.gnu.org/) compiler 
* In Windows system any VC++ package, e.g. [Microsoft Visual Studio Community](https://visualstudio.microsoft.com/vs/community/)

# Repository structure
Folder [**src**](https://github.com/parthian-sterlet/sniper/tree/main/src) contains the [major](https://github.com/parthian-sterlet/sniper/blob/main/src/sniperr.cpp) and some supporting C++ source code files.  

Folder [**run**](https://github.com/parthian-sterlet/sniper/tree/main/run) contains two command lines, implementing the tool pipeline for example RNA-seq data.

Folder [**examples**](https://github.com/parthian-sterlet/sniper/tree/main/bin/examples) contains files required as the functional examples of the tool.

Folder [**genomes**](https://github.com/parthian-sterlet/sniper/tree/main/genomes) contains whole genome annotations required for mentioned above functional examples. 

# How to compile
* In Linux system: 
```
git clone https://github.com/parthian-sterlet/sniperr
cd gromosega/run
chmod a+x build.sh
./build.sh
cd ../genomes
tar -xvzf protcod_dm6_m1kb_p100_tss_272tbp.tab.tar.gz
cd ../run

```
* In Windows system:

separate compilation of all source files in VC++

# Algorithm
Input data include a list of SNPs and a collection of human/mouse TFBS motifs ([Hocomoco, version 14](https://hocomoco14.autosome.org/)). An [input file with SNPs] should have the following columns: chromosome name, chromosome position,  (chromosomeMotif recognition scores are converted to the uniform scale (Tsukanov et al., 2022). For each motif and each recognition threshold, the expected recognition rate (ERR) is calculated on the whole-genome set of protein-coding gene promoters as the fraction of all tested positions carrying predicted sites. This give for each motif a table 'Recognition threshold  vs. −Log<sub>10</sub>(ERR)’. For each 
