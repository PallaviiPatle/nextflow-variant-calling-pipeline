process VARIANT_CALLING {

    tag "${bam.baseName}"

    publishDir "results/variants", mode: 'copy'

    input:
    path bam
    path ref_files

    output:
    path "${bam.baseName}.vcf"

    script:
    def fasta = ref_files.find { it.name.endsWith('.fa') }

    """
    ${params.bcftools_bin} mpileup -f ${fasta} ${bam} > ${bam.baseName}.pileup
    ${params.bcftools_bin} call -mv -Ov -o ${bam.baseName}.vcf ${bam.baseName}.pileup
    """
}