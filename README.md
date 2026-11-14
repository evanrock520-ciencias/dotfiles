# Dotfiles

Configuración personal de MangoWM y del escritorio, conservando Noctalia.
Cada paquete replica las rutas relativas al directorio personal.

## Aplicar con GNU Stow

```bash
cd ~/.dotfiles
stow --simulate --verbose --target="$HOME" --no-folding $(cat packages.txt)
stow --target="$HOME" --no-folding $(cat packages.txt)
```

En otro equipo, clonar en `~/.dotfiles` e instalar GNU Stow primero.
Los archivos existentes deben respaldarse y retirarse antes de enlazar: Stow
avisa de los conflictos. No usar `--adopt` sin revisar qué se incorporaría.

## Guardar cambios

```bash
cd ~/.dotfiles
git status
git add <archivos>
git commit -m "Describe el cambio"
```

Para retirar los enlaces de un paquete: `stow --target="$HOME" --no-folding -D mango`.
Esto conserva los archivos del repositorio.

## Alcance

Incluye escritorio, temas, lanzadores, terminales, Bash, Fish (sin variables de
sesión), Starship y Neovim. `packages.txt` enumera los paquetes.
Starship se guardó como archivo con el contenido del tema activo.
No incluye contraseñas, perfiles de navegador, historial, datos de aplicaciones,
wallpapers, fuentes ni los binarios de las herramientas. Hay rutas personales
y dependencias del equipo original que deberán adaptarse en otro equipo.

Noctalia puede regenerar temas; revisar `git status` después de cambiar colores.
Los enlaces son por archivo para conservar las carpetas y los archivos locales
que no se versionan. Noctalia sigue habilitada.
