#!/bin/bash
########################################################
#               PROJECT 1 — BASh Basic                 #
########################################################

# 1. Print your name
echo "Thanura"

# 2. Create a folder titled your name
mkdir Thanura

# 3. Create biocomputing folder and cd into it
mkdir biocomputing && cd biocomputing

# 4. Download required files
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.fna
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.gbk
wget https://raw.githubusercontent.com/HackBio-Internship/Bash_NGS_Starters/refs/heads/main/biocomp_samp/wildtype.gbk

# 5. Move .fna file into your name folder
mv wildtype.fna ../Thanura/

# 6. Delete duplicate .gbk file
rm wildtype.gbk.1 2>/dev/null

# 7. Check if .fna is mutant or wildtype
echo "Checking for mutant TATA box..."
grep -i "tatatata" ../Thanura/wildtype.fna

# 8. If mutant, save matching lines
grep -i "tatatata" ../Thanura/wildtype.fna > mutant_tata_lines.txt

# 9. Count lines in .gbk (excluding header)
echo "Line count (excluding header):"
tail -n +2 wildtype.gbk | wc -l

# 10. Print sequence length (LOCUS)
echo "LOCUS line:"
grep "LOCUS" wildtype.gbk

# 11. Print source organism
echo "SOURCE line:"
grep "SOURCE" wildtype.gbk

# 12. List all gene names
echo "Gene names:"
grep "/gene=" wildtype.gbk

# 13. Clear terminal and show history
clear
history

# 14. List files in both folders
echo "Files in Thanura folder:"
ls ../Thanura
echo "Files in biocomputing folder:"
ls 

########################################################
#               PROJECT 2 — BIO TOOLS                  #
########################################################


# 1. Activate base conda
conda activate base

# 2. Create environment
conda create -n funtools -y

# 3. Activate environment
conda activate funtools

# 4. Install figlet
conda install -c conda-forge figlet -y

# 5. Run figlet
figlet "Thanura"

# 6–13. Install bioinformatics tools
conda install -c bioconda bwa -y
conda install -c bioconda blast -y
conda install -c bioconda samtools -y
conda install -c bioconda bedtools -y
conda install -c bioconda spades -y
conda install -c bioconda bcftools -y
conda install -c bioconda fastp -y
conda install -c bioconda multiqc -y