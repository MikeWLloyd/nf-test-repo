process parse_reverse {
    input:
    val str
    output:
    val result
    script:
    result = str.reverse()
    """
    echo $result
    """
}
