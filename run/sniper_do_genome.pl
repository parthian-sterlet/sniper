#!/usr/bin/perl
use 5.8.1; use strict; use warnings; 

my ($cmd, $path_exe, $path_genome_in, $path_out, $genome_release, $path_genome_web, $genome_file_fa);
my ($filei_snp_list, $filei_motifs_binary, $filei_tfclass, $err_thresh$fileo_list, $fileo_sta, $fileo_tfdist);

if(scalar(@ARGV)==0){ die "Wrong arguments!";}

$path_exe=             $ARGV[0]; # path to executable: fasta_muliplefiles.exe, sniperr.exe, fasta_to_plain0.exe
$path_genome_in=       $ARGV[1]; # path of reference genome in FASTA format, respective genome in PLAIN format also will be there
$path_data=            $ARGV[2]; # path of input data (SNP list, motifs)
$path_out=             $ARGV[3]; # path for output data
$genome=               $ARGV[4]; # genome, hg38 mm10 rn6 zf11 dm6 ce235 sc64 sch294 at10 gm21 zm73 mp61
$path_genome_web=      $ARGV[5]; # path to reference genome in FASTA format, e.g. https://ftp.ensembl.org/pub/release-116/fasta/homo_sapiens/dna/ for the link https://ftp.ensembl.org/pub/release-116/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz
$genome_file_fa=       $ARGV[6]; # reference genome file in FASTA format,    e.g.                     Homo_sapiens.GRCh38.dna.primary_assembly.fa for the link https://ftp.ensembl.org/pub/release-116/fasta/homo_sapiens/dna/Homo_sapiens.GRCh38.dna.primary_assembly.fa.gz
$filei_snp_list=       $ARGV[7]; # input list of SNPs
$filei_motifs_binary=  $ARGV[8]; # binary file of a motif collection
$filei_tfclass=        $ARGV[9]; # table of TFClass for motifs
$err_thresh=           $ARGV[10]; # double ERR threshold
$fileo_list=           $ARGV[11]; # output file, list of switches
$fileo_sta=            $ARGV[12]; # output file, statistics of switches
$fileo_tfdist=         $ARGV[13]; # output file, statistics of switches

if ( -d "$path_out"){
    print "Directory already exist.\n";
}
else{
   mkdir($path_out)
   or die("Can't create directory \"$path_out\": $!\n");
}

$cmd= "$path_exe/fasta_muliplefiles.exe ${path_in}${genome_fa} ${path_in}${chr} 0 .fa";
print "$cmd\n";
system $cmd;

$cmd= "$path_exe/fasta_to_plain0.exe ${path_genome_in} ${genome_release}";
print "$cmd\n";
system $cmd;

$cmd= "$path_exe/sniperr.exe ${path_genome_in} ${genome_release} ${path_data}${filei_snp_list} ${path_data}${filei_motifs_binary} ${$err_thresh} ${$filei_tfclass} ${fileo_list} ${fileo_sta} ${fileo_tfdist}";
print "$cmd\n";
system $cmd;


#Sintax: 1 path_genome 2char genome (hg38 mm39) 3file_in snp_list 4input binary files score_ERR_table
# 5input TFClasss 6double ERRthresh 7output file_list 8output file_sta 9output file_tfdist
