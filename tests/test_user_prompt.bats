# vi: ts=4 sw=4 ft=bash et
#
# shellcheck shell=bash

setup() {

    SHARED_CODE_DIR="${BATS_TEST_DIRNAME}/../lib"

    # shellcheck disable=SC1091
    source "${SHARED_CODE_DIR}/user_prompt"
}

@test "Prueba la validación de una respuesta afirmativa (con mayúsculas y sin acentos) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "SI"

    [[ "${status}" == 0 ]]
}

@test "Prueba la validación de una respuesta afirmativa (con minúsculas y sin acentos) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "si"

    [[ "${status}" == 0 ]]
}

@test "Prueba la validación de una respuesta afirmativa (con minúsculas y acentos) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "sí"

    [[ "${status}" == 0 ]]
}

@test "Prueba la validación de una respuesta afirmativa (con mayúsculas y acentos) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "SÍ"

    [[ "${status}" == 0 ]]
}

@test "Prueba la validación de una respuesta negativa (con mayúsculas) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "NO"

    [[ "${status}" == 1 ]]
}

@test "Prueba la validación de una respuesta negativa (con minúsculas) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "no"

    [[ "${status}" == 1 ]]
}

@test "Prueba la validación de una respuesta negativa (con mayúsculas y minúsculas) a una entrada de confirmación" {

    run is_prompt_reply_affirmative "No"

    [[ "${status}" == 1 ]]
}
