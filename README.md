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
Input data include a list of SNPs and a collection of human/mouse TFBS motifs ([Hocomoco, version 14](https://hocomoco14.autosome.org/)). This motif collection include 1594 TFBS motifs for 1106 TFs; one motif motif was excluded from the original collection] of [Vorontsov et al. (2022)]((https://doi.org/10.1093/nar/gkad1077)) due to its too low ERR values ([Levitsky et al., 2019](https://doi.org/10.1093/nar/gkz800)). An [input file with SNPs](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence.txt) have in the first an arbitrary header, all next lines should have at least six following columns: SNP iD from [dbSNP](https://www.ncbi.nlm.nih.gov/snp/), chromosome name, chromosome position, a notation of an allele (e.g. T>A, A>T,C or G>A,C,T), a significance (which is known for some SNPs) and an arbitrary name of related trait. Notations of alleles T>A, A>T,C or G>A,C,T imply that one, two, or three pairs of nucleotide sequences should be checked. Raw motif recognition scores are converted to the uniform scale ([Tsukanov et al., 2022](https://doi.org/10.3389/fpls.2022.938545)) as follows. For each motif and each recognition threshold, the expected recognition rate {(ERR<sub>k</sub>)} is calculated on the whole-genome set of protein-coding gene promoters as the fraction of all tested positions carrying predicted sites for certain raw recognition threshold Thr<sub>k</sub>, here the index k reflects certain fraction of predicted sites. The uniform thresholds are defined as {ε<sub>k</sub>} = {−Log<sub>10</sub>(ERR<sub>k</sub>)}. This gives for each motif a table 'Thr<sub>k</sub> vs. ε<sub>k</sub>}’. 

The tool requires two recognition thresholds ε: 
+ ε<sub>N</sub> defines an absence of predicted site even with a low affinity (default value of 3);
+ ε<sub>Y</sub> a presence of a reliable site with at least moderate affinity.

Let for a pair of alleles S<sub>REF</sub> and S<sub>ALT</sub> are nucleotide sequences. To predicted a switch we require  meeting of both reciprocal criteria for certain motifs M<sub>i</sub> and  M<sub>j</sub>: 
+ {ε(M<sub>i</sub>,S<sub>REF</sub>) ≥ ε<sub>Y</sub> AND ε(M<sub>i</sub>,S<sub>ALT</sub>) < ε<sub>N</sub>} - a site of M<sub>i</sub> emerges/fades in the reference/alternative allele;
+ {ε(M<sub>j</sub>,S<sub>ALT</sub>) ≥ ε<sub>Y</sub> AND ε(M<sub>j</sub>,S<sub>REF</sub>) < ε<sub>N</sub>} - a site of M<sub>j</sub> emerges/fades in the alternative/reference allele.

# Source code and command line arguments
1. path to whole genome sequences of chromosomes in plain format (the last symbol of path must be '/' and '\\' for Linux and Windows platforms, respectively), see the example of these files in PLAIN format for [the reference sequence of *S. cerevisiae* genome](https://github.com/parthian-sterlet/sniper/blob/main/genomes/sc64/Saccharomyces_cerevisiae.R64-1-1.dna.toplevel.fa) in [this folder](https://github.com/parthian-sterlet/sniper/tree/main/genomes/sc64) 
2. species and genome release (values for mammals _H. sapiens_ hg38, hg19, _M. musculus_ mm39, m10, arabidopsis *Arabidopsis thaliana* (TAIR10) at10, and baker's yeast *Saccharomyces cerevisiae* R64-1-1 sc64). 
3. input file - a list of SNPs in a described above format (e.g., a line for one SNP: rs544973988 chr22 42625602 G>C 0.05 Trait_type) 
4. input binary files Score_ERR_table 
5input TFClasss 
6double ERRthresh 
7output file_list 
8output file_sta 
9output file_tfdist
