# Sniper
Detection of allele-specific switches of transcription factor binding by single nucleotide polymorphisms (SNP) data and computed expected recognition rates (ERR) for the transcription factor binding site (TFBS) motif collection. 

# Description
A SNP means that at a single genomic position, there are two alleles defined by two different nucleotides, these alleles are called reference and alternative ones. The Sniper tool takes an input list of SNPs and finds among them so called switches [Abramov et al., 2021](https://doi.org/10.1038/s41467-021-23007-0). A switch implies that there are two transcription factors (TFs) with reciprocally predicted binding in the two alleles. i.e. the prediction of a binding motif for one TF arises/fades for the reference/alternative alleles, and motif for another another is predicted conversely, it arises/fades for the alternative/reference alleles. A case of predicted switch can imply a certain change in a pattern gene transcription regulationб up to complete activation or repression of gene expression.

# Requirements
The source code is written in C++ language. To compile executables from the source code you need:

* In Linux system, C++ compiler, e.g. [GCC](https://gcc.gnu.org/) compiler 
* In Windows system any VC++ package, e.g. [Microsoft Visual Studio Community](https://visualstudio.microsoft.com/vs/community/)

# Repository structure
Folder [**src**](https://github.com/parthian-sterlet/sniper/tree/main/src) contains the [major](https://github.com/parthian-sterlet/sniper/blob/main/src/sniperr.cpp) and some supporting C++ source code files.  

Folder [**run**](https://github.com/parthian-sterlet/sniper/tree/main/run) contains two command lines, implementing the tool pipeline for an example list of SNP data.

Folder [**examples**](https://github.com/parthian-sterlet/sniper/tree/main/bin/examples) contains files required as the functional examples of the tool.

Folder [**genomes**](https://github.com/parthian-sterlet/sniper/tree/main/genomes) contains whole genome annotations required for mentioned above functional examples. 

# How to compile
* In Linux system: 
```
git clone https://github.com/parthian-sterlet/sniperr
cd sniper/run
chmod a+x build.sh
./build.sh
cd ../examples
cat h14core_hs1594.binary.tar.gz > h14core_hs1594.binary.tar.gz
tar -xvzf h14core_hs1594.binary.tar.gz
cd ../run

```
* In Windows system:

separate compilation of all source files in VC++

# Algorithm
Input data include a list of SNPs and a collection of human/mouse TFBS motifs ([Hocomoco, version 14](https://hocomoco14.autosome.org/)). This motif collection include 1594 TFBS motifs for 1106 TFs; one motif motif was excluded from the original collection] of [Vorontsov et al. (2022)]((https://doi.org/10.1093/nar/gkad1077)) due to its too low ERR values ([Levitsky et al., 2019](https://doi.org/10.1093/nar/gkz800)). An [input file with SNPs](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence.txt) have in the first an arbitrary header, all next lines should have at least six following columns: SNP iD from [dbSNP](https://www.ncbi.nlm.nih.gov/snp/), chromosome name, chromosome position, a notation of an allele (e.g. T>A, A>T,C or G>A,C,T), a significance (which is known for some SNPs) and an arbitrary name of related trait. Notations of alleles T>A, A>T,C or G>A,C,T imply that one, two, or three pairs of nucleotide sequences should be checked. Raw motif recognition scores are converted to the uniform scale ([Tsukanov et al., 2022](https://doi.org/10.3389/fpls.2022.938545)) as follows. For each motif and each recognition threshold, the expected recognition rate {(ERR<sub>k</sub>)} is calculated on the whole-genome set of protein-coding gene promoters as the fraction of all tested positions carrying predicted sites for certain raw recognition threshold Thr<sub>k</sub>, here the index k reflects certain fraction of predicted sites. The uniform thresholds are defined as {ε<sub>k</sub>} = {−Log<sub>10</sub>(ERR<sub>k</sub>)}. This gives for each motif a table 'Thr<sub>k</sub> vs. ε<sub>k</sub>}’. 

The tool requires two recognition thresholds ε: 
+ ε<sub>N</sub> defines an absence of predicted site even with a low affinity (default value of 3);
+ ε<sub>Y</sub> a presence of a reliable site with at least moderate affinity.

Let S<sub>REF</sub> and S<sub>ALT</sub> are short nucleotide sequences centered at the genome position of a given SNP for a pair of alleles. To predict a switch we should find at least two motifs M<sub>i</sub> and  M<sub>j</sub> satisfying two reciprocal criteria: 
+ {ε(M<sub>i</sub>,S<sub>REF</sub>) ≥ ε<sub>Y</sub> AND ε(M<sub>i</sub>,S<sub>ALT</sub>) < ε<sub>N</sub>} - a site of M<sub>i</sub> emerges/fades in the reference/alternative allele;
+ {ε(M<sub>j</sub>,S<sub>ALT</sub>) ≥ ε<sub>Y</sub> AND ε(M<sub>j</sub>,S<sub>REF</sub>) < ε<sub>N</sub>} - a site of M<sub>j</sub> emerges/fades in the alternative/reference allele.

# Source code and command line arguments
1. path to whole genome sequences of chromosomes in plain format (the last symbol of path must be '/' and '\\' for Linux and Windows platforms, respectively), see the example of these files in PLAIN format for [the reference sequence of *S. cerevisiae* genome](https://github.com/parthian-sterlet/sniper/blob/main/genomes/sc64/Saccharomyces_cerevisiae.R64-1-1.dna.toplevel.fa) in [this folder](https://github.com/parthian-sterlet/sniper/tree/main/genomes/sc64) 
2. species and genome release (values for mammals _H. sapiens_ hg38, hg19, _M. musculus_ mm39, m10, arabidopsis *Arabidopsis thaliana* (TAIR10) at10, and baker's yeast *Saccharomyces cerevisiae* R64-1-1 sc64). 
3. input file - a list of SNPs in a described above format (e.g., a line for one SNP: rs544973988 chr22 42625602 G>C 0.05 Trait_type), [example input file with SNPs](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence.txt)
4. input binary file for the collection of PWM motifs, available options: collections of motifs for human from [Hocomoco v14](http://hocomoco14.autosome.ru/) and for plants from [JASPAr2026](https://jaspar.elixir.no/), see archive files in [partners folder](https://github.com/parthian-sterlet/sniper/tree/main/partners), [1594 human motifs from Hocomoco](https://github.com/parthian-sterlet/metarea/blob/main/partners/h14core_hs1594.binary) and [869 plant motifs from JASPAr2026_for plants](https://github.com/parthian-sterlet/metarea/blob/main/partners/jaspar26_plants869.binary). These files in the binary format integrate for each motif if a collection the motif length, PFM, PWM, and total number of raw recognition thresholds, and the full list of thresholds and ε values. The binary files for PWM models are generated by [PWM thresholds selection program](https://github.com/parthian-sterlet/mcot-kernel/blob/master/src/pwm_thr_err/pwm_iz_pwm_thr_dist0.cpp) from [MCOT](https://github.com/parthian-sterlet/mcot-kernel). 
5. input file - the list of motifs from a collection and their classification in the TFClasss/Plant-TFClass hierarchy, [example for Hocomoco collection](https://github.com/parthian-sterlet/sniper/blob/main/examples/hocomoco14_tfclass_hs1594).
6. double - a threshold value ε<sub>Y</sub> = −Log<sub>10</sub>(ERR<sub>Y</sub>), default values: the milder 3.5 and stringer 4 options.
7. output file - a list of predicted switching cases of allele-specific binding, a list includes SNP ID from dbSNP, its chromosome name and position, for the reference and alternative alleles are shown nucleotide types / ε values / motif IDs / TFClass numerical codes for TFs / TF names / family names / class names, and a trait name provided in input data, [example output list of predicted switches](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence_list).
8. output file - a common statistics file includes: SNP ID from dbSNP; its chromosome name and position; a notation of an allele such as T>A, A>T,C or G>A,C,T; and a total count of predicted switch cases for input data, [example output statistics for predicted switches](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence_sta).
9. output file - a distribution of predicted switches in the TFClass/Plant-TFClass hierarchy, [example output distribution of predicted switches](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence_tfdist). The output distribution for each TF displays its name, number of motifs per TF,	family and class names and TFClass numerical code of TF, a total number of predicted switches per TF, numbers of predicted switches per TF with emerging site in the reference and alternative alleles,	permille frequencies of switches in the reference and alternative alleles, [example output distribution for predicted switches](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence_tfdist)

# Command line examples

## Preliminary 1. Preparation of a whole genome in PLAIN format from the same genome in FASTA format

## Preliminary 2. Computation of threshold for an arbitrary collection of TFBS motifs

## Main. Switch search
We illustrated Sniper tool with a Lactase persistence case in human ([Cohen et al., 2025](https://doi.org/10.1111/ahg.12575)). Lactase Persistence (LP) is the genetic trait that determines the continued expression of the enzyme lactase into adulthood. LP has undergone recent, rapid positive selection since the advent of animal domestication and dairying in some human populations. It was reviewed that genetic LP basis included two small relatively closely located clusters of two and three SNPs {rs4988235, rs41380347, rs41525747} and {rs869051967, rs869051967}. They located in the intron 13 if the [MCM6 gene](https://www.genenames.org/data/gene-symbol-report/hgnc_id/HGNC:6949), a neighbor of the [LCT gene](https://www.genenames.org/data/gene-symbol-report/hgnc_id/HGNC:6530) for lactase. [Example input file](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence.txt) compiles these two clusters of five SNPs. While European / Middle East populations were linked only with the first cluster, African populations were related to both ([Cohen et al., 2025](https://doi.org/10.1111/ahg.12575)). This review concluded that LP in these human populations evolved through altered binding of the TFs POU2F1, GATA6, FOXA1 and ETS1 acting in concert. There were some _in vivo_ and _in vitro_ data supporting this hypothesis. Output data of the Sniper tool, [the list of predicted switches](https://github.com/parthian-sterlet/sniper/blob/main/examples/Lactase_persistence_list) confirmed that (a) generally alternative alleles have more reliable TFBS than reference alleles, and (b) specific for alternative alleles binding of several mentioned above TFs is approved, and (c) potential TFs with binding the the reference alleles are predicted. 
