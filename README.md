# Dotfiles

Configuración personal de MangoWM, Noctalia, Bash, Fish, Neovim y otras aplicaciones.
Instala chezmoi y ejecuta estos comandos desde la raíz del clon.

```bash
chezmoi init --source "$PWD"
chezmoi diff
chezmoi apply --dry-run --verbose
chezmoi apply
```

Si cambias desde Stow, revisa los enlaces en `chezmoi diff`. Al aplicar, chezmoi
sustituye los enlaces de Stow por archivos gestionados. Starship conserva su
enlace al tema de Stellar. Guarda el repositorio de Stow como respaldo y usa
chezmoi para los cambios posteriores.

## Guardar cambios

Para editar una plantilla como la de Fish, usa `chezmoi edit ~/.config/fish/config.fish`
y aplica el cambio con `chezmoi apply ~/.config/fish/config.fish`.
Para guardar cambios hechos directamente en un archivo sin plantilla:

```bash
chezmoi re-add ~/.config/kitty/kitty.conf
chezmoi cd
git diff
```

Noctalia puede regenerar los temas. Revisa `chezmoi status` y usa `chezmoi re-add`
con las rutas que quieras conservar. Para cambiar el tema de Starship, revisa
también el enlace en `~/.config/starship.toml` y la configuración de Stellar.

Las plantillas usan el directorio personal de cada equipo. Los fondos de
pantalla, las fuentes y los programas se instalan por separado.
