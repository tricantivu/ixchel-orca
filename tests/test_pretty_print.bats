# vi: ts=4 sw=4 ft=bash et

# shellcheck shell=bash

bats_require_minimum_version 1.5.0

setup() {

    SHARED_CODE_DIR="${BATS_TEST_DIRNAME}/../lib"

    # shellcheck disable=SC1091
    source "${SHARED_CODE_DIR}/pretty_print"
}

@test "Prueba la escritura de mensajes de error" {

    run --separate-stderr show_script_error "¡Oops, algo malo ha sucedido!"

    [[ -z "${output}" ]]
    [[ -n "${stderr}" ]]
    [[ "${#stderr_lines[@]}" -eq 1 ]]
}

@test "Prueba la escritura de mensajes informativos" {

    run --separate-stderr show_script_message "¡Lee este mensaje para entender lo qué está pasando!"

    [[ -n "${output}" ]]
    [[ -z "${stderr}" ]]
    [[ "${#lines[@]}" -eq 1 ]]
}

@test "Prueba la impresión del encabezado en la lista de archivos a modificar" {

    input_files=("Foo" "Bar" "Baz")

    run show_input_file_list "${input_files[@]}"

    [[ "${lines[0]}" =~ ^[[:upper:]][[:alpha:]]+( [[:alpha:]]+)*:$ ]]
}

@test "Prueba la impresión de la lista de archivos a modificar" {

    input_files=("a.slrm" "b.slrm" "c.slrm")

    run show_input_file_list "${input_files[@]}"

    [[ "${lines[1]}" =~ ^[[:blank:]]"1. ${input_files[0]}"$ ]]
    [[ "${lines[2]}" =~ ^[[:blank:]]"2. ${input_files[1]}"$ ]]
    [[ "${lines[3]}" =~ ^[[:blank:]]"3. ${input_files[2]}"$ ]]
}
