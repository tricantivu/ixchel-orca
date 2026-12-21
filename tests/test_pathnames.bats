# vi: ts=4 sw=4 ft=bash et
#
# shellcheck shell=bash

setup() {

    SHARED_CODE_DIR="${BATS_TEST_DIRNAME}/../lib"

    # shellcheck disable=SC1091
    source "${SHARED_CODE_DIR}/pathnames"
}

@test "Prueba la extracción de la extensión de un archivo a partir de una ruta no vacía" {

    run extract_file_extension "foobarbaz.slrm"

    [[ "${output}" == "slrm" ]]
    [[ "${status}" == 0 ]]
}

@test "Prueba la extracción de la última extensión de un archivo a partir de una ruta no vacía" {

    run extract_file_extension "fizzbuzz.abc.def.ghi"

    [[ "${output}" == "ghi" ]]
    [[ "${status}" == 0 ]]
}

@test "Prueba la extracción de la extensión de un archivo a partir de una ruta vacía" {

  run extract_file_extension ""

  [[ "${output}" == "" ]]
  [[ "${status}" == 0 ]]
}
