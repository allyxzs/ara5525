# 💦 ARA 5525 · Planificador · Ahorro de Agua

[![CI](https://github.com/allyxzs/ara5525/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5525/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5525/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5525/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5525/)

## Acerca de
Agente local-first y trilingüe para **Ahorro de Agua** en el rol de **Planificador**. Planifica tareas, plazos, presupuesto y cuenta regresiva.

- 💦 Primeros pasos en ahorro de agua
- 💦 Rutina de ahorro de agua
- 💦 Errores comunes en ahorro de agua
- 💦 Revisión de ahorro de agua

## Captura
![ARA 5525 screenshot](docs/screenshot.png)

## Demostración
![ARA 5525 demo](docs/demo.gif)

## Cómo usar
Abre la página en vivo, elige English, Português o Español (la elección se guarda) y usa las herramientas de la página. Tus entradas se guardan automáticamente en este navegador.

## Privacidad y límites
Todo funciona localmente: los datos quedan en tu navegador (localStorage), sin cuentas y sin rastreo. Herramienta educativa: orientación general, sin sustituir organismos oficiales y profesionales.

## Desarrollo
Crystal is the primary language: the tested core lives in `src/ara5525.cr` with specs in `spec/ara5525_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
