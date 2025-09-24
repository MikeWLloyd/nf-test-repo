#!/usr/bin/env nextflow

nextflow.enable.dsl=2

include { parse_uppercase } from './modules/parse_uppercase.nf'
include { parse_reverse } from './modules/parse_reverse.nf'

params.input_strings = ['foo', 'bar', 'baz']

workflow {
    Channel.from(params.input_strings)
        | parse_uppercase
        | parse_reverse
        | view { it -> println "Final output: ${it}" }
}
