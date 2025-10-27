# log-archive.sh

Herramienta CLI para archivar registros del sistema de forma automatizada.  
Este script permite comprimir y almacenar registros antiguos en un directorio dedicado, manteniendo el sistema limpio y organizado.

Proyecto publicado en: [https://roadmap.sh/projects/log-archive-tool](https://roadmap.sh/projects/log-archive-tool)

## Características

- Comprime registros en formato `.tar.gz`
- Guarda los archivos en un directorio `archives/`
- Registra la fecha y hora de cada archivo en `archive.log`
- Se ejecuta desde la línea de comandos con un argumento

## Requisitos

- Sistema operativo Linux o WSL
- Bash shell
- Acceso a comandos estándar: `tar`, `date`, `mkdir`, `echo`

## Instalación

1. Clona el repositorio:
   ```bash
   git clone https://github.com/yovidev/log-archive
   cd log-archive