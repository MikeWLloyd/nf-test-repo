process parse_uppercase {
    input:
    val str
    output:
    val result
    script:
    result = str.toUpperCase()
    """
    echo $result
    """
}
