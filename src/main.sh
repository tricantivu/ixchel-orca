#!/bin/bash

# Añade código de depuración en scripts de SLURM generados por ORCA6.
# Copyright (C) 2026 Alejandro Cervera
#
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License
# as published by the Free Software Foundation; either version 2
# of the License, or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program; if not, see
# <https://www.gnu.org/licenses/>.

# vi: ts=4 sw=4 ft=bash et
#
# shellcheck shell=bash

source lib/pathnames
source lib/constants
source lib/pretty_print
source lib/slurm_parsing
source lib/user_prompt

# shellcheck disable=SC2155
readonly SCRIPT_NAME="$(basename "$0")"

usage() {

    cat << USAGE
Sintáxis de script: ${SCRIPT_NAME} ARCHIVO...
Descripción: Añade código de depuración en scripts de SLURM generados por ORCA6.

Opciones:
    -h
        Muestra información de uso y ayuda.

Ejemplos:

    1.
        $ ${SCRIPT_NAME} a.slrm b.slrm c.slrm

    2.
        $ ORCA6 foobarbaz.inp qintel 26
        $ scancel <Identificador de trabajo>
        $ ${SCRIPT_NAME} foobarbaz.slrm
USAGE
}

main() {

    while getopts ":h" option; do
        case "${option}" in
            ("h")
                usage
                return 0
            ;;
            (":")
                show_script_error "-${OPTARG}: No se le especificaron argumentos a la opción, ejecute '${SCRIPT_NAME} -h' para obtener información y ejemplos de uso."
                return 2
            ;;
            ("?")
                show_script_error "-${OPTARG}: Se especificó una opción desconocida, ejecute '${SCRIPT_NAME} -h' para obtener información y ejemplos de uso."
                return 2
            ;;
        esac
    done

    shift $(( OPTIND - 1 ))

    if [[ "$#" -eq 0 ]]; then
        show_script_error "No se especificaron rutas de archivos SLRM, intente de nuevo con al menos una ruta o ejecute '${SCRIPT_NAME} -h' para obtener información y ejemplos de uso."
        return 2
    fi

    input_files=("$@")

    if ! check_input_files "${input_files[@]}"; then
        return 2
    fi

    show_input_file_list "${input_files[@]}"

    prompt_reply="$(prompt_user_confirmation "¿Está seguro de continuar con la modificación de los archivos?")"

    if is_prompt_reply_affirmative "${prompt_reply}"; then
        process_input_files "${input_files[@]}"
    else
        show_script_message "Se ha cancelado la modificación de los archivos"
    fi
}

main "$@"
