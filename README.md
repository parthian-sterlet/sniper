# SNiPER
Detection of single nucleotide polymorphisms (SNPs) associated with switches in transcription factor binding site motifs by the motif's Expected Recognition rate. 

# Description
SNPs define for each genomic position two alleles defined by two distinct nucleotides, a reference and alternative ones. The SNiPER tool takes an input list of SNPs and defines among them so called switches. A switch implies that there are two motifs mutually exclusively predicted in two alleles. i.e. the prediction of one motif arises/fades for the reference/alternative alleles, and another motifs is predicted conversely.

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
