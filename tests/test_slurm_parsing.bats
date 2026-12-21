# vi: ts=4 sw=4 ft=bash et

# shellcheck shell=bash

setup() {

    SHARED_CODE_DIR="${BATS_TEST_DIRNAME}/../lib"

    # shellcheck disable=SC1091
    source "${SHARED_CODE_DIR}/slurm_parsing"
}

# shellcheck disable=SC2155
readonly VALID_SLRM_FILE_PATH="$(cd "${BATS_TEST_DIRNAME}" && pwd)/dummy_files/stage100001_orca.slrm"

@test "Prueba la detección de un archivo SLRM sin permiso de lectura" {

    temp_file="$(mktemp -p "${BATS_TEST_TMPDIR}" "${RANDOM}.XXXXXX.slrm")"
    chmod a-r -- "${temp_file}"

    run looks_like_slrm_file "${temp_file}"

    [[ "${status}" == 1 ]]
}

@test "Prueba la detección de un archivo SLRM sin 'shebang'" {

    temp_file="$(mktemp -p "${BATS_TEST_TMPDIR}" "${RANDOM}.XXXXXX.slrm")"

    run looks_like_slrm_file "${temp_file}"

    [[ "${status}" == 1 ]]
}

@test "Prueba la detección de un archivo SLRM sin directivas de 'sbatch'" {

    temp_file="$(mktemp -p "${BATS_TEST_TMPDIR}" "${RANDOM}.XXXXXX.slrm")"

    # La constante "SLRM_FILE_SHEBANG" está en el espacio de nombres sin la
    # necesidad de ejecutar "source lib/constants" al inicio de la prueba
    # porque "lib/slurm_parsing" ya hace eso.
    cat >> "${temp_file}" << TEST_FILE_CONTENT
${SLRM_FILE_SHEBANG}

true
false
:
TEST_FILE_CONTENT

    run looks_like_slrm_file "${temp_file}"

    [[ "${status}" == 1 ]]
}

@test "Prueba la detección de un archivo SLRM válido" {

    run looks_like_slrm_file "${VALID_SLRM_FILE_PATH}"

    [[ "${status}" == 0 ]]
}

@test "Prueba la obtención del número de línea con la última directiva de 'sbatch' en un archivo SLRM" {

    temp_file="$(mktemp -p "${BATS_TEST_TMPDIR}" "${RANDOM}.XXXXXX.slrm")"

    cat > "${temp_file}" << TEST_FILE_CONTENT
${SLRM_FILE_SHEBANG}

#SBATCH --job-name=foobarbaz.slrm
#SBATCH --partition=abcdefghi
#SBATCH --ntasks-per-node=1729
#SBATCH --ntasks=2026
#SBATCH --mem=2027G
#SBATCH --output=foobarbaz.log
#SBATCH --error=foobarbaz.err
#SBATCH --account=john
#SBATCH --array=1,6,16-32

true
false
:
TEST_FILE_CONTENT

    run get_last_sbatch_directive_line_number "${temp_file}"

    [[ "${output}" == 11 ]]
}

@test "Prueba la adición del código depuración en un archivo SLRM" {

    cp -- "${VALID_SLRM_FILE_PATH}" "${BATS_TEST_TMPDIR}"

    dummy_file="${BATS_TEST_TMPDIR}/$(basename "${VALID_SLRM_FILE_PATH}")"
    added_debug_code_file="${BATS_TEST_TMPDIR}/added_debug_code"

    last_sbatch_directive_line_number="$(get_last_sbatch_directive_line_number "${VALID_SLRM_FILE_PATH}")"

    debug_code_line_count="$(wc -l -- "${DEBUG_CODE_FILE_PATH}" | cut -d " " -f 1)"

    add_debug_code_to_input_file "${dummy_file}"

    start_debug_code_line=$(( last_sbatch_directive_line_number + 1 ))
    end_debug_code_line=$(( last_sbatch_directive_line_number + debug_code_line_count ))

    sed -n "${start_debug_code_line},${end_debug_code_line}p" "${dummy_file}" >> "${added_debug_code_file}"

    run diff -- "${added_debug_code_file}" "${DEBUG_CODE_FILE_PATH}"

    [[ "${status}" == 0 ]]
}
