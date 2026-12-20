# Proyecto Ixchel-ORCA

[![CI](https://github.com/tricantivu/ixchel-orca/actions/workflows/ci.yml/badge.svg)](https://github.com/tricantivu/ixchel-orca/actions/workflows/ci.yml)

[![Dependabot Updates](https://github.com/tricantivu/ixchel-orca/actions/workflows/dependabot/dependabot-updates/badge.svg)](https://github.com/tricantivu/ixchel-orca/actions/workflows/dependabot/dependabot-updates)

## ¿Qué es esto?

Un repositorio para alojar los scripts y programas desarrollados para el
proyecto *Desarrollo de código para la gestión eficiente de recursos de cómputo
de alto rendimiento en cálculos de química cuántica* de PECI Otoño 2026.

## ¿Cómo se usa?

1. Instale la última versión de [Git](https://git-scm.com/install) y [Bash](https://www.gnu.org/software/bash) versión 5 o superior.

  > [!TIP]
  > Para consultar las versiones disponibles en los repositorios de otras
  > distribuciones, le recomiendo el sitio web [Repology](https://repology.org).
  >
  > - Enlaces de Repology:
  >   - [Bash](https://repology.org/project/bash/versions).
  >   - [Git](https://repology.org/project/git/versions).

  - En Fedora Linux (con DNF5):

  ```shell
  dnf install git 'bash >= 5'
  ```

  - En Debian:

  ```shell
  apt install git && apt satisfy 'bash (>= 5)'
  ```

2. Clone el repositorio.

  ```shell
  git clone https://github.com/tricantivu/ixchel-orca.git
  ```

3. Ejecute el archivo de punto de entrada del programa o script que desee.

> [!IMPORTANT]
> Asegúrese de ejecutar el archivo de punto de entrada desde el directorio raíz
> del repositorio. De lo contrario, la ejecución del programa o script puede
> fallar.

```shell
./src/main.sh -h
```

## Pruebas

El repositorio incluye pruebas de unidad en el directorio [`tests`](tests/),
las cuales puede ejecutar con [BATS](https://bats-core.readthedocs.io/en/stable).

> [!IMPORTANT]
> Asegúrese de ejecutar las pruebas desde el directorio raíz del repositorio.

```shell
bats tests/
```

Adicionalmente, se usa [ShellCheck](https://www.shellcheck.net) para checar el
código dentro de los scripts.

```shell
shellcheck -x src/main.sh lib/*
```
