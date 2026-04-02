process ALIGN {

    tag "${reads.baseName}"

    input:
    path reads
    path ref_files  // includes .fa + index files

    output:
    path "${reads.baseName}.sam"

    script:
    def fasta = ref_files.find { it.name.endsWith('.fa') }

    """
    ${params.bwa_bin} mem ${fasta} ${reads} > ${reads.baseName}.sam
    """
} 