# super-man

Manual práctico de comandos Linux (Fedora / ASO) pensado para sustituir al `man` clásico en el día a día: abre tus propios apuntes con formato y colores en la terminal, ejemplos copiables, índice rápido, filtrado inteligente y buscador con `/`.

## Uso

```bash
super-man                  # Abre el manual completo (pulsa '/' para buscar, 'q' para salir)
super-man chmod            # Filtra por comando
super-man contraseña       # Filtra por palabra en español (ignora mayúsculas y tildes)
super-man cuotas           # Muestra la sección completa de cuotas XFS
super-man -s remount       # Abre el manual completo saltando directo a 'remount'
super-man -l               # Lista todos los capítulos y secciones disponibles
super-man --update         # Descarga la última versión desde GitHub
super-man --help           # Muestra todas las opciones
```

### Controles dentro del manual (igual que `man`)
* **`/` + palabra + `Enter`**: buscar texto hacia adelante (sin distinguir mayúsculas).
* **`n` / `N`**: ir a la siguiente / anterior coincidencia.
* **`Flechas` / `RePág` / `AvPág`**: desplazarse.
* **`g` / `G`**: saltar al principio / al final.
* **`q`**: salir.

> **Cero dependencias obligatorias:** Si tienes `glow` o `bat` instalados (`sudo dnf install -y glow`), los usa para renderizar Markdown con colores avanzados. Si estás en una máquina virtual sin internet, usa su renderizador ANSI integrado + `less` (ya preinstalado en Fedora).

---

## Instalación

### 1. Desde Internet (GitHub)
Para todo el sistema (recomendado):
```bash
curl -sSL https://raw.githubusercontent.com/TU-USUARIO/super-man/main/install.sh | sudo bash
```

Solo para tu usuario (sin necesitar `sudo`):
```bash
curl -sSL https://raw.githubusercontent.com/TU-USUARIO/super-man/main/install.sh | bash -s -- --user
```

### 2. Desde un Pendrive (100% Offline)
Copia esta carpeta `super-man/` al pendrive, conéctalo a la máquina virtual y ejecuta:
```bash
cd /ruta/del/pendrive/super-man
sudo bash install.sh
```
*(Usa `bash install.sh --user` si no tienes permisos de `sudo`).*

### 3. Vía `dnf` con Fedora COPR (Opcional)
Este proyecto incluye `packaging/super-man.spec` para compilar un paquete `.rpm` en [Fedora COPR](https://copr.fedorainfracloud.org/):
```bash
sudo dnf copr enable TU-USUARIO/super-man
sudo dnf install -y super-man
```

---

## Cómo actualizar el manual

1. Edita tus apuntes en `docs/super-man.md`.
2. Sube los cambios a tu repositorio de GitHub (`git add . && git commit -m "Actualizar apuntes" && git push`).
3. En cualquier máquina virtual con internet, ejecuta:
   ```bash
   sudo super-man --update
   ```
   *(O si actualizas por pendrive offline, copia la carpeta actualizada y vuelve a lanzar `sudo bash install.sh`).*

## Desinstalación

```bash
sudo bash uninstall.sh          # Si lo instalaste en el sistema (/usr/local)
bash uninstall.sh --user        # Si lo instalaste solo para tu usuario (~/.local)
```
