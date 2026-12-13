# SUPER-MAN — Manual Práctico de Linux (Fedora / ASO)

> [!TIP]
> **Controles dentro de `super-man`:**
> * **`/` + palabra + `Enter`**: Buscar cualquier texto hacia adelante (igual que `Ctrl+F`).
> * **`n` / `N`**: Ir a la siguiente / anterior coincidencia de búsqueda.
> * **`Flechas` / `RePág` / `AvPág`**: Desplazarse por el documento.
> * **`q`**: Salir del manual.

---

## 0. Índice Rápido de Comandos (Chuleta General)

| Categoría | Comando | Para qué sirve (Resumen rápido) |
| :--- | :--- | :--- |
| **Básicos** | `whoami` | Muestra qué usuario eres actualmente |
| **Básicos** | `pwd` | Muestra la ruta del directorio actual |
| **Básicos** | `id` | Muestra UID, GID y grupos de un usuario |
| **Básicos** | `sudo` | Ejecuta un comando con permisos de superusuario (`root`) |
| **Básicos** | `clear` / `poweroff` / `reboot` | Limpia pantalla / Apaga / Reinicia el sistema |
| **Básicos** | `man` | Manual oficial del sistema (secciones clave: `1` y `5`) |
| **Archivos** | `cd` | Cambia de directorio (`..`, `/`, `-`) |
| **Archivos** | `ls` | Lista el contenido de un directorio (`-l`, `-la`, `-lt`, `-lh`, `-R`, `-ld`) |
| **Archivos** | `mkdir` | Crea directorios (`-p` crea subdirectorios anidados) |
| **Archivos** | `touch` | Crea archivos vacíos o cambia sus fechas (`-a`, `-t`, `-d`) |
| **Archivos** | `cp` / `mv` | Copia (`-r` directorios, `-p` atributos) / Mueve o renombra |
| **Archivos** | `rm` / `rmdir` | Elimina archivos (`-ri`, `-rf`) / Elimina directorios vacíos |
| **Archivos** | `cat` / `head` / `tail` | Muestra todo el archivo / Primeras `N` líneas / Últimas `N` líneas |
| **Archivos** | `ln` | Crea enlaces duros (`ln`) o simbólicos/blandos (`ln -s`) |
| **Editores** | `nano` / `gedit` / `vi` | Editores de texto en consola y entorno gráfico (`&`, `bg`) |
| **Filtros** | `sort` | Ordena líneas alfabéticamente o por números (`-n`, `-r`, `-t`, `-k`) |
| **Filtros** | `cut` | Extrae columnas por delimitador (`-d: -f1,7`) o por bytes (`-b`) |
| **Filtros** | `tr` | Sustituye o traduce un carácter por otro (`tr ':' ' '`) |
| **Filtros** | `uniq` | Filtra o cuenta (`-c`) duplicados consecutivos (usar tras `sort`) |
| **Filtros** | `grep` | Filtra líneas por patrón o expresión regular (`-i`, `-v`, `-c`, `-n`, `-E`) |
| **Filtros** | `wc` | Cuenta líneas (`-l`), palabras (`-w`) o bytes (`-c`) |
| **Paquetes y Red** | `dnf` / `whereis` | Instala/busca paquetes en Fedora / Busca ubicación de un binario |
| **Paquetes y Red** | `ip a` / `curl` | Muestra IP de red (`inet`) / Descarga contenido de una URL |
| **Permisos** | `chmod` / `umask` | Cambia permisos (`0-7` o `u/g/o/a +-= rwx`) / Máscara por defecto |
| **Permisos** | `chown` / `chgrp` | Cambia propietario (`usuario:grupo`) / Cambia grupo de un archivo |
| **Usuarios** | `useradd` / `groupadd` | Crea un usuario (`-c`, `-g`, `-G`, `-e`) / Crea un grupo |
| **Usuarios** | `usermod` / `newgrp` | Modifica usuario (`-a -G`) / Cambia grupo primario temporalmente |
| **Contraseñas** | `passwd` / `chpasswd` | Cambia contraseña / Cambia contraseñas de forma masiva con tubería |
| **Contraseñas** | `chage` | Configura caducidad y expiración de contraseñas (`/etc/shadow`) |
| **Scripts Bash** | `if` / `while` / `case` | Condicionales (`(( ))`, `[[ ]]`), bucles y selección por patrones |
| **Scripts Bash** | `read` / `shift` / `exec` | Lee datos o vectores (`-a`), desplaza argumentos (`$1`), abre canales (`3<`) |
| **Procesos** | `top` / `ps` / `pstree` | Monitor en tiempo real / Lista procesos (`-aux`, `-eo`) / Árbol de procesos |
| **Procesos** | `pgrep` / `kill` / `pkill` | Busca PID por nombre / Mata proceso por PID o por nombre (`killall`) |
| **Procesos** | `jobs` / `fg` / `bg` | Lista tareas en segundo plano / Trae a primer plano / Envía a segundo plano |
| **Prioridad** | `nice` / `renice` | Lanza proceso con prioridad (`-20` a `19`) / Cambia prioridad en vivo |
| **Planificación** | `at` / `atq` / `atrm` / `batch` | Tareas programadas una sola vez / Cola de tareas / Cuando baje carga |
| **Planificación** | `crontab` | Planifica tareas periódicas recurrentes (`crontab -e`) |
| **Servicios** | `systemctl` / `firewall-cmd` | Gestiona servicios, targets y cgroups de `systemd` / Abre puertos firewall |
| **Recursos** | `systemd-run` / `systemd-cgls` | Lanza scope con límites de recursos / Muestra árbol de `cgroups` |
| **Hardware** | `uname` / `lscpu` / `free` | Info del kernel / Info de CPU y núcleos / Uso de memoria RAM |
| **Hardware** | `vmstat` / `uptime` / `time` | Estadísticas de CPU-RAM-E/S / Tiempo encendido y carga / Tiempo de ejecución |
| **Búsqueda** | `find` / `which` / `file` / `stat` | Busca archivos por filtros (`-type`, `-size`, `-perm`, `-exec`) / Metadatos e inodos |
| **Discos** | `lsblk` / `parted` / `dd` | Esquema de discos y UUID (`--fs`) / Crea particiones / Clona o crea bloques |
| **Discos** | `df` / `du` | Espacio libre/inodos de particiones (`-h`, `-i`) / Tamaño de carpetas (`-sh`, `-ch`) |
| **Montaje** | `mkfs.xfs` / `mount` / `umount` | Formatea en XFS / Monta (`-o remount,ro`) y desmonta (`/etc/fstab`) |
| **LVM** | `pvcreate` / `vgcreate` / `lvcreate` | Volúmenes físicos (PV), grupos de volúmenes (VG) y volúmenes lógicos (LV) |
| **XFS** | `xfs_info` / `xfs_admin` / `xfs_repair` | Info de XFS / Cambia etiqueta (`-L`) o UUID (`-U`) / Repara partición desmontada |
| **Swap y RAM** | `mkswap` / `swapon` / `swapoff` / `tmpfs` | Crea, activa y desactiva área Swap (`-a`) / Almacenamiento volátil en RAM |
| **Cuotas XFS** | `xfs_quota` / `quota` | Cuotas de disco por usuario (`-u`), grupo (`-g`), proyecto (`-p`) y `timer` |

---

# 1. Comandos Básicos y Uso del Manual

## whoami, clear, poweroff, reboot, pwd — Comandos básicos de sesión y sistema
* **`whoami`**: Muestra qué usuario eres en la sesión actual.
* **`pwd`**: Imprime la ruta completa del directorio donde estás situado (*Print Working Directory*).
* **`clear`**: Limpia la pantalla de la consola.
* **`poweroff`**: Apaga el ordenador.
* **`reboot`**: Reinicia el ordenador.

```bash
whoami
pwd
clear
```

## man — Manual del sistema y cómo leer la sinopsis
Muestra toda la información oficial relacionada con un comando. Para salir se pulsa **`q`**.

```bash
man [nº_de_sección] <comando>
```

> [!IMPORTANT]
> **De cara al examen:** Podemos usar `man` en el examen. Las secciones más importantes son:
> * **Sección 1 (`man 1 comando`)**: Comandos de usuario ejecutables.
> * **Sección 5 (`man 5 fichero`)**: Formatos de archivos de configuración (ej. `man 5 passwd`, `man 5 fstab`).

**Cómo interpretar el apartado `SYNOPSIS` de un manual:**
* **`[-abc]`**: Admite una o varias de esas opciones juntas o por separado.
* **`-a | -b`**: Alternativa excluyente (usas una **o** la otra, no ambas).
* **`[algo]`**: Todo lo que vaya entre corchetes `[ ]` es **opcional**.
* **`[file]`**: Indica la ruta del documento o fichero.

## sudo, passwd, id — Superusuario, contraseñas e identificadores de usuario
* **`sudo <comando>`**: Da permisos de superusuario (`root`), solicita tu contraseña y ejecuta la instrucción. Si ya eres `root`, puedes omitirlo.
* **`passwd`**: Cambia/restaura la contraseña del usuario actual (pide primero la actual y luego la nueva dos veces).
* **`id [usuario]`**: Imprime el identificador del usuario (`UID`), su grupo primario (`GID`) y sus grupos secundarios.
  * **`id -u [usuario]`**: Muestra **únicamente** el número `UID`.

```bash
# Ejecutar un programa como administrador (pide password del usuario)
sudo firefox

# Cambiar contraseña actual
passwd

# Ver información completa de ID y grupos, o solo el UID numérico
id
id -u usuario1
```

---

# 2. Gestión de Documentos y Directorios

## cd — Cambiar de directorio y moverse por rutas
Cambia del directorio actual al directorio indicado.

* **`cd <nombre>`**: Entra en la carpeta indicada.
* **`cd ..`**: Vuelve al directorio padre (un nivel atrás).
* **`cd /`**: Va directamente al directorio raíz del sistema.
* **`cd -`**: Vuelve exactamente a la ruta anterior en la que estuviste antes del último `cd`.
* **`cd` (sin nada)**: Te lleva a tu directorio personal (`/home/usuario`).

```bash
cd /home/luis/Escritorio
cd ..
cd -
```

## mkdir — Crear carpetas y estructuras de directorios
Crea un directorio en la ubicación actual o en la ruta indicada.

* **`-p`**: Permite crear toda una jerarquía de `directorio/subdirectorio` de golpe aunque las carpetas intermedias no existan todavía.

```bash
# Crear carpeta simple en el directorio actual
mkdir saludo

# Crear árbol completo de directorios de una sola vez
mkdir -p proyecto/src/scripts
```

## touch — Crear archivos vacíos y modificar fechas de acceso/modificación
Crea un archivo vacío si no existe. Si ya existe, actualiza sus marcas de tiempo.

* **`-a`**: Fuerza la actualización **solo** de la fecha de acceso.
* **`-t <AAAAMMDDhhmm>`**: Actualiza las fechas de acceso y modificación a una fecha concreta (formato numérico muy rígido).
* **`-d "<fecha>"`**: Igual que `-t`, pero con un formato de fecha mucho más amigable (`"AAAA-MM-DD"`).

```bash
# Crear un archivo vacío
touch prueba.txt

# Actualizar fecha de acceso con formato rígido (-t) vs formato amigable (-d)
touch -a -t 202601010000 ejemplo.txt
touch -a -d "2026-01-01" ejemplo.txt
```

## cp, mv, rm, rmdir — Copiar, mover, renombrar y eliminar archivos o carpetas

### `cp` (Copiar)
Crea una copia del archivo/directorio en la ruta de destino (el archivo pasa a existir en ambos sitios).
* **`-r`**: Obligatorio para copiar **directorios** y todo su contenido de forma recursiva.
* **`-p`**: Preserva las características originales (permisos, propietario y fechas).

```bash
# Copiar un archivo a otra carpeta
cp prueba.txt /home/luis/Escritorio/saludo

# Copiar una carpeta entera (con todos sus archivos y subcarpetas) a otra ruta
cp -r /home/luis/Escritorio/apuntes /home/luis/Documentos/copia_apuntes
```

### `mv` (Mover o Renombrar)
Mueve el archivo/directorio a la ubicación deseada (deja de existir en el origen). Si el destino está en la misma carpeta con otro nombre, **renombra** el archivo.

```bash
# Mover archivo a otra carpeta
mv prueba.txt /home/luis/Escritorio/hola

# Renombrar archivo en el mismo directorio
mv viejo_nombre.txt nuevo_nombre.txt
```

### `rm` y `rmdir` (Eliminar)
* **`rm <archivo>`**: Elimina archivos en la ubicación actual o en la ruta indicada.
* **`rmdir <directorio>`**: Elimina un directorio **solo si está completamente vacío**.
* **`rm -ri <directorio>`**: Elimina un directorio y su contenido pidiendo confirmación interactiva paso a paso.
* **`rm -rf <directorio>`**: Elimina directorio y contenido de golpe sin pedir confirmación (`-f` = *force*).

```bash
# Borrar archivo local o por ruta absoluta
rm prueba.txt
rm /home/luis/Escritorio/prueba.txt

# Borrar directorio con confirmación (-ri)
rm -ri carpeta_antigua
```

## ls — Listar contenido de directorios, permisos y archivos ocultos
Muestra el contenido de un directorio.

* **`ls -l [directorio]`**: Muestra listado largo con información detallada (permisos, enlaces, propietario, grupo, tamaño y fecha).
* **`ls -la [directorio]`**: Muestra todos los archivos, incluidos los **ocultos** (los que empiezan por punto `.`).
* **`ls -lt` / `ls -lh`**: Ordena los archivos por última hora de modificación (`-t`) / Muestra el tamaño en formato legible (`-h`: KB, MB, GB).
* **`ls -R [directorio]`**: Muestra el contenido de cada carpeta y subcarpeta de forma recursiva.
* **`ls -ld <directorio>`**: Muestra las propiedades y propietario **del propio directorio**, en vez de listar lo que tiene dentro.
* **Rutas `./` y `../`**: `./direccion` busca desde el directorio actual; `../direccion` busca desde el directorio padre.
* **Comodines en `ls`**:
  * `*` (cualquier cadena de caracteres): `ls *.x` muestra todo lo que termine en `.x`.
  * `?` (un único carácter cualquiera): `ls ?epe.txt` muestra `pepe.txt`, `lepe.txt`, etc.

```bash
ls -la
ls -lth /var/log
ls -ld /home/usuario1
ls *.txt
ls ?epe.txt
```

## cat, head, tail — Visualizar contenido de archivos por consola
* **`cat <fichero1> [fichero2...]`**: Muestra todo el contenido del archivo. Si le pasas varios archivos, los concatena uno tras otro.
* **`head -n <N> <fichero>`**: Muestra las **`N` primeras líneas** del archivo.
  * **`head -n -<X> <fichero>`**: Muestra todo el archivo **hasta** las últimas `X` líneas (excluye las `X` últimas).
* **`tail -n <N> <fichero>`**: Muestra las **`N` últimas líneas** del archivo.
  * **`tail -n +<X> <fichero>`**: Muestra desde la línea `X` hasta el final.

> [!NOTE]
> Si ejecutas `cat`, `head` o `tail` sin indicar nombre de fichero, quedan a la espera de procesar lo que escribas por teclado o lo que les llegue por una tubería (`|`).

```bash
# Ver archivo en otra ruta
cat carpeta/subcarpeta/archivo.txt

# Ver las 5 primeras líneas o todo menos las 3 últimas
head -n 5 /etc/passwd
head -n -3 /etc/passwd

# Ver las 10 últimas líneas
tail -n 10 /var/log/messages
```

## nano, gedit — Editores de texto y ejecución en segundo plano (`&`, `bg`)
* **`nano <archivo>`**: Abre un editor de texto sencillo directamente dentro de la terminal (`Ctrl+O` guardar, `Ctrl+X` salir).
* **`gedit <archivo> &`**: Abre el editor de texto gráfico de GNOME.
  * **Importante (`&` y `bg`)**: Al abrir un programa gráfico desde la terminal, esta se queda bloqueada hasta que lo cierres. Si añades **`&`** al final (`gedit notas.txt &`), se abre en **segundo plano** y puedes seguir usando la consola.
  * Si se te olvida poner `&`, pulsa **`Ctrl + Z`** en la terminal (pausa el programa) y escribe **`bg`** para mandarlo a segundo plano sin cerrarlo.

```bash
nano script.sh
gedit documento.txt &
```

---

# 3. Filtros, Tuberías y Procesamiento de Texto

## sort — Ordenar líneas alfabética o numéricamente por columnas
Por defecto ordena las líneas por orden alfabético.

* **`-n`**: Ordena por valor **numérico**.
* **`-r`** / **`-nr`**: Orden inverso (*reverse*). Con `-nr` ordena numéricamente de **mayor a menor**.
* **`-t<carácter>`**: Define el carácter separador de columnas (ej. `-t:` para `/etc/passwd`).
* **`-k <X>`**: Indica el número de campo/columna (`X`) por el que se quiere ordenar.

```bash
# Ordenar numéricamente y quedarse con la primera o las dos primeras líneas
cat name.txt | sort -n | head -1
cat name.txt | sort -n | head -2

# Ordenar /etc/passwd alfabéticamente por el campo 1 (separado por ':')
sort -t: -k 1 /etc/passwd

# Ordenar /etc/passwd numéricamente por el campo 3 (UID) de mayor a menor
sort -nr -t: -k 3 /etc/passwd
```

## cut, tr — Extraer columnas/campos o bytes y sustituir caracteres

### `cut` (Cortar por campos o por bytes)
Extrae campos delimitados por un carácter (como un CSV separado por `,` o `/etc/passwd` separado por `:`).
* **`-d '<sep>'`**: Indica el carácter delimitador.
* **`-f <campos>`**: Indica el número o números de campo a extraer (`-f1,7` extrae el 1 y el 7; `-f1-3` del 1 al 3).
* **`-b <bytes>`**: Corta directamente por posición de **bytes** (no requiere `-d`).

```bash
# Extraer solo el nombre de usuario (campo 1) y su shell (campo 7) en /etc/passwd
cut -d: -f1,7 /etc/passwd

# Extraer los campos 1, 5 y 7
cut -d: -f1,5,7 /etc/passwd

# Extraer los bytes del 1 al 3 y del 5 al 8 de cada línea
cut -b 1-3,5-8 /etc/passwd
```

### `tr` (Traducir / Sustituir caracteres)
Sustituye un carácter por otro leyendo desde la entrada estándar (`<` o tubería `|`).

```bash
# Sustituir todos los dos puntos ':' por espacios ' ' al mostrar /etc/passwd
tr ':' ' ' < /etc/passwd
```

## uniq — Contar o filtrar líneas duplicadas consecutivas
Analiza líneas duplicadas que estén **consecutivas** (pegadas una debajo de otra). Por eso **siempre conviene combinarlo antes con `sort`**.

* **`-c`**: Cuenta cuántas veces aparece cada línea.
* **`-d`**: Muestra **solo** las líneas que estén repetidas.
* **`-u`**: Muestra **únicamente** las líneas que aparecen una sola vez.

```bash
# Contar cuántos usuarios tienen asignada cada shell en el sistema
cut -d: -f7 /etc/passwd | sort | uniq -c
```

## grep — Buscar patrones y expresiones regulares en archivos
Filtra y muestra solo las líneas que coincidan con un patrón de texto o expresión regular.

```bash
grep [opciones] 'patrón_o_texto' [fichero]
```

**Opciones principales para memorizar:**
* **`-i`** (*ignore case*): No distingue entre mayúsculas y minúsculas (encuentra `Error`, `ERROR` y `error`).
* **`-v`** (*invert match*): **Invierte la búsqueda**. Muestra todas las líneas que **NO** coinciden con el patrón (imprescindible para limpiar comentarios `#` en archivos de configuración).
* **`-c`** (*count*): No muestra las líneas; solo devuelve el **número total** de líneas que coincidieron.
* **`-n`** (*line number*): Muestra el número de línea del archivo donde encontró la coincidencia.
* **`-E`** (*extended regex*): Permite usar expresiones regulares avanzadas como agrupaciones `()`, el operador O `|` o cuantificadores `+`.

```bash
# Buscar la palabra PATH en todos los archivos dentro de /etc/
grep PATH /etc/*

# Buscar líneas que empiecen (^) por 'root' o 'usuario1' ignorando mayúsculas (-i)
grep -Ei '^(root|usuario1):' /etc/passwd

# Contar (-c) cuántas palabras del diccionario empiezan por la letra 'a' o 'A'
grep -ic "^a" /usr/share/dict/words

# Buscar usuarios cuya línea termine ($) exactamente en '/bin/bash'
grep -E '/bin/bash$' /etc/passwd

# Limpiar un archivo de configuración: ocultar comentarios (empiezan por #) y líneas vacías (^$)
grep -Ev '^(#|$)' /etc/ssh/sshd_config
```

---

# 4. Comodines, Expansiones, Tuberías y Redirecciones

## Expansiones de llaves `{}` y comodines (`*`, `?`)
* **Opciones / Flags (`-l`, `-a`)**: Modificadores que alteran el comportamiento de un comando.
* **Comodines (`*`, `?`)**: Representan caracteres al buscar nombres de ficheros existentes.
* **Expansiones de llaves (`{ }`)**: Generan múltiples combinaciones de cadenas o rangos numéricos/alfabéticos (`{inicio..fin..salto}`) para aplicar un comando a muchas cosas de un solo golpe.

```bash
# 1. Creación masiva de estructuras de carpetas en un solo paso (3 trimestres con 2 subcarpetas cada uno)
mkdir -p curso_2026/T{1..3}/{informes,datos}

# 2. Generar 10 ficheros de prueba numerados (01 al 10) rápidamente
touch log_servidor_{01..10}.txt

# 3. Secuencias con salto: de la 'a' a la 'z' de 3 en 3, o del 1 al 10 de 2 en 2
echo {a..z..3}
echo {1..10..2}
```

## Flujos, Tuberías (`|`) y Redirecciones (`<`, `>`, `>>`, `2>`, `>&2`)
Todo proceso en Linux tiene **1 canal de entrada y 2 canales de salida**:
* **Canal `0` (`stdin`)**: Entrada estándar (teclado).
* **Canal `1` (`stdout`)**: Salida estándar normal (pantalla).
* **Canal `2` (`stderr`)**: Salida de errores (pantalla).

### Operadores de redirección y tuberías

| Operador | Nombre | Qué hace |
| :---: | :--- | :--- |
| **`cmd1 \| cmd2`** | **Tubería (*Pipe*)** | Concatena comandos: la salida normal de `cmd1` entra directamente como entrada a `cmd2`. |
| **`cmd < fichero`** | **Entrada** | El comando lee los datos desde `fichero` en lugar del teclado. |
| **`cmd > fichero`** | **Sobrescribir** | Guarda la salida normal (canal 1) en `fichero`. Si no existe lo crea; **si existe, borra lo anterior**. |
| **`cmd >> fichero`** | **Añadir (*Append*)** | Guarda la salida normal al **final** de `fichero`, conservando lo que ya tenía. |
| **`cmd 2> fichero`** | **Redirigir errores** | Desvía **solo los errores (canal 2)** a un fichero para que no salgan por pantalla (`2>/dev/null` los descarta). |
| **`cmd >&2`** | **Enviar a canal 2** | Envía una salida normal al canal de errores (muy usado con `echo "error" >&2` en scripts). |

```bash
# Pasar /etc/passwd como entrada a wc -l para contar sus líneas
wc -l < /etc/passwd

# Guardar (sobrescribiendo) la lista de archivos de /etc en un fichero
ls -l /etc > listado_etc.txt

# Añadir la fecha y hora actual al final de un registro sin borrar lo anterior
date >> registro_arranques.log

# Desviar solo los errores de permisos a errores.log
ls /home /root 2> errores.log

# Guardar el resultado normal en un fichero y los errores en otro distinto
ls /directorio > resultado.txt 2> errores.log
```

---

# 5. Instalación de Paquetes (`dnf`), Red (`ip`, `curl`) y Editor `vi`

## whereis, dnf — Buscar e instalar paquetes en Fedora
* **`whereis <programa>`**: Busca binarios, código fuente y manuales instalados en el sistema y muestra su ruta.

```bash
whereis tar bzip2
```

* **`dnf`**: Gestor de paquetes de Fedora. Estructura general:
  `[sudo] dnf <acción> [opciones] <paquetes...>`
  * **`dnf search <texto>`**: Busca paquetes en el catálogo de Fedora.
  * **`dnf list <nombre>`**: Lista paquetes disponibles e instalados que coincidan con el nombre o prefijo.
  * **`sudo dnf install [-y] <paq1> <paq2>...`**: Instala uno o varios paquetes separados por espacio. El flag **`-y`** responde "sí" automáticamente a todas las preguntas de confirmación.
  * **`sudo dnf remove <paquete>`**: Desinstala un paquete.

```bash
dnf search tar
dnf list vim*

# Ultra-instalación de varios paquetes sin preguntas de confirmación (-y)
sudo dnf install -y gnome-shell gnome-terminal nautilus firefox gedit
```

## ip a, curl — Consultar dirección IP y descargar páginas web
* **`ip a`**: Muestra la configuración de las tarjetas de red del ordenador. En el 2º segmento (interfaz activa como `eth0` o `enp0s3`), el campo **`inet`** muestra tu dirección IP.
* **`curl <enlace>`**: Se conecta a una URL y descarga/muestra el código de la página web por terminal.

```bash
ip a
curl https://example.com
```

## vi, vim — Comandos esenciales del editor Vi / Vim
Instalación de la versión mejorada: `sudo dnf install -y vim-enhanced`.
En `vi` se empieza en **Modo Normal/Comando** (volver siempre a él pulsando **`Esc`**).

### Guardar y Salir (en Modo Normal)

| Comando | Acción |
| :--- | :--- |
| **`:w`** | Guardar los cambios realizados. |
| **`:x`** (o `:wq`) | Salir guardando los cambios realizados. |
| **`:q`** | Salir sin guardar (falla si hay cambios pendientes). |
| **`:q!`** | Salir sin guardar **forzando e ignorando** los cambios pendientes. |

### Edición de Texto en `vi`

| Tecla | Acción |
| :---: | :--- |
| **`i`** | Entra en **modo inserción** antes del cursor para empezar a escribir (pulsar `Esc` al terminar). |
| **`o`** | Crea una nueva línea debajo del cursor y entra directamente en **modo inserción**. |
| **`x`** | Borra el carácter que hay exactamente bajo el cursor (sin entrar en modo inserción). |
| **`r`** | Reemplaza el carácter bajo el cursor por la siguiente letra que pulses. |
| **`yy`** | Copia la línea completa sobre la que está el cursor. |
| **`p`** | Pega la línea/palabra copiada o cortada debajo de la posición del cursor. |
| **`dd`** | Corta/borra la línea completa sobre la que está el cursor (puedes pegarla en otro sitio con `p`). |
| **`dw`** | Corta/borra desde el cursor hasta el final de la palabra actual. |
| **`cw`** | Borra la palabra actual y entra en **modo inserción** para sustituirla por otra. |

---

# 6. Permisos, Usuarios, Grupos y Contraseñas

## chmod — Permisos de archivos y directorios (Octal, Simbólico y Especiales)

Al ejecutar `ls -l`, los primeros 10 caracteres (ej. `drwxrwxr-x`) indican:
1. **1º carácter (`d` / `-` / `l`)**: Tipo de archivo (`d` = directorio, `-` = fichero regular, `l` = enlace simbólico).
2. **Caracteres 2-4 (`rwx`)**: Permisos del **Usuario propietario (`u`)**.
3. **Caracteres 5-7 (`rwx`)**: Permisos del **Grupo propietario (`g`)**.
4. **Caracteres 8-10 (`r-x`)**: Permisos para el **Resto de usuarios / Otros (`o`)**.

### 1. Modo Octal (`0-7`)
Orden: **`chmod [Usuario][Grupo][Otros] <archivo>`**

| Valor Octal | Lectura (`r` = 4) | Escritura (`w` = 2) | Ejecución (`x` = 1) | Significado |
| :---: | :---: | :---: | :---: | :--- |
| **7** | `r` | `w` | `x` | Lectura, escritura y ejecución (`4+2+1`) |
| **6** | `r` | `w` | `-` | Lectura y escritura (`4+2`) |
| **5** | `r` | `-` | `x` | Lectura y ejecución (`4+1`) |
| **4** | `r` | `-` | `-` | Solo lectura (`4`) |
| **3** | `-` | `w` | `x` | Escritura y ejecución (`2+1`) |
| **2** | `-` | `w` | `-` | Solo escritura (`2`) |
| **1** | `-` | `-` | `x` | Solo ejecución (`1`) |
| **0** | `-` | `-` | `-` | Sin ningún permiso (`0`) |

```bash
# Quitar todos los permisos a todos (d---------)
sudo chmod 000 hola

# Propietario todo (7), grupo lectura y ejecución (5), otros nada (0)
chmod 750 script.sh
```

### 2. Modo Simbólico (Letras)
Estructura: **`chmod [Quién][Operador][Permisos] <archivo>`**
* **Quién**: `u` (usuario propietario), `g` (grupo), `o` (otros), `a` (todos: `u+g+o`).
* **Operador**:
  * **`+`**: Añade los permisos indicados conservando los que ya tenía.
  * **`-`**: Quita los permisos indicados.
  * **`=`**: Asigna **exactamente** esos permisos (sustituye los que había). Si no se pone nada detrás del `=` (ej. `go=`), **quita todos los permisos**.
* **Permisos**: `r` (lectura), `w` (escritura), `x` (ejecución).

```bash
# Añadir permiso de ejecución a todos los usuarios
sudo chmod a+x ejemplo.txt

# Dar lectura/escritura al dueño y dejar sin ningún permiso a grupo y otros
chmod u=rw,go= ejemplo.txt

# Dueño todo (rwx), grupo lectura y ejecución (rx), y a otros quitarles todo
chmod u=rwx,g=rx,o-rwx backup.sh

# Dar ejecución a todos los archivos cuyo nombre empiece por 'pr'
chmod +x pr*
```

### 3. Permisos Especiales (`+t` Sticky Bit y `+s` SetUID/SetGID)
* **Sticky Bit (`chmod +t <directorio>` o `chmod o+t`)**: En un directorio compartido, hace que los ficheros dentro **solo puedan ser eliminados o renombrados por su dueño o por `root`**.
* **SetUID / SetGID (`chmod u+s` / `chmod g+s <programa>`)**: Hace que un archivo ejecutable se ejecute con los permisos de su usuario propietario (`u+s`) o de su grupo propietario (`g+s`). En un directorio (`g+s`), hace que todo lo que se cree dentro herede el grupo del directorio.
* *Nota*: Si al hacer `ls -l` la letra especial aparece en **mayúscula (`S` o `T`)**, significa que el bit especial está activo pero falta el permiso de ejecución (`x`) debajo.

```bash
# Caso típico de Sticky Bit (+t): Carpeta compartida donde todos pueden crear archivos (777),
# pero nadie puede borrar ni renombrar los archivos de otro compañero (aparece 'rwxrwxrwt' en ls -ld)
sudo mkdir /compartido
sudo chmod 777 /compartido
sudo chmod +t /compartido

# SetGID (g+s) en carpeta compartida: todo archivo creado dentro hereda el grupo de la carpeta
sudo chmod g+s /compartido
```

## chown, chgrp — Cambiar propietario y grupo de archivos o directorios
* **`sudo chown <usuario>[:<grupo>] <archivo>`**: Cambia el usuario propietario y, opcionalmente (separado por `:`), también el grupo propietario. Requiere `sudo`.
  * **`-R`**: Aplica el cambio de forma **recursiva** a un directorio, todos sus subdirectorios y todo su contenido.
* **`chgrp <grupo> <archivo>`**: Cambia únicamente el grupo al que pertenece el archivo o directorio.
  * *Nota*: Si no eres `root`, solo puedes asignar un archivo a un grupo al que tú pertenezcas.

```bash
# Cambiar propietario a 'carlos' y grupo a 'desarrollo'
sudo chown carlos:desarrollo /opt/script.py

# Cambiar propietario de toda una carpeta y sus subcarpetas recursivamente
sudo chown -R carlos:desarrollo /opt/proyecto/

# Cambiar solo el grupo del archivo informe.pdf al grupo 'profesores'
chgrp profesores informe.pdf
```

## umask — Máscara de permisos por defecto al crear archivos
Modifica los permisos por defecto que tendrán todos los archivos y carpetas que crees a partir de ese momento (dura hasta que cierres la terminal).

* **Cómo se calcula**: `umask` indica qué permisos se **quitan/restan** sobre la base máxima:
  * **Archivos regulares (base `666`)**: Con el `umask 022` por defecto → `666 - 022 = 644` (`rw-r--r--`).
  * **Directorios (base `777`)**: Con el `umask 022` por defecto → `777 - 022 = 755` (`rwxr-xr-x`).

```bash
# Configurar umask 077 para que nadie más que el propietario tenga permisos sobre lo nuevo
umask 077
touch clave_secreta.txt     # Se crea con 600 (rw-------)
mkdir carpeta_secreta       # Se crea con 700 (rwx------)
```

## useradd, groupadd, usermod, chpasswd, newgrp, gpasswd — Gestión de usuarios y grupos
* **`sudo useradd [opciones] <usuario>`**: Crea un nuevo usuario (con valores por defecto si no se indican opciones).
  * **`-c "Texto"`**: Añade un comentario o nombre completo al usuario.
  * **`-g <grupo>`**: Asigna dicho grupo como **grupo primario**.
  * **`-G <grupo1,grupo2>`**: Asigna **grupos secundarios**.
  * **`-e AAAA-MM-DD`**: Añade una fecha de expiración de la cuenta.
* **`sudo groupadd <grupo>`**: Crea un grupo nuevo.
* **`sudo usermod -a -G <grupo> <usuario>`**: Añade un grupo secundario a un usuario ya existente.
  * > [!WARNING]
    > Si no pones **`-a`** (*append*), `usermod -G` **reemplaza y borra** todos los grupos secundarios que ya tenía el usuario.
* **`sudo chpasswd`**: Asigna contraseñas (incluso a muchos usuarios en lote) leyendo pares `usuario:contraseña` por la entrada estándar (tubería).
* **`newgrp <grupo>`**: El usuario actual pasa a utilizar ese grupo como grupo primario de forma temporal en la sesión.
  * Si el grupo tiene contraseña (asignada con **`gpasswd <grupo>`**), cualquier usuario que la conozca puede cambiar a ese grupo; si no tiene contraseña, solo los miembros del grupo pueden usar `newgrp`.

```bash
# Crear usuarios con comentario, grupo primario y fecha de expiración
sudo useradd -c "Ana García - RRHH" ana
sudo useradd -g contabilidad ana
sudo useradd -e 2026-12-31 Pepe

# Añadir usuario existente a un grupo secundario sin borrar los anteriores (-a -G)
sudo usermod -a -G wheel ana

# Asignar contraseña desde tubería sin prompt interactivo
echo "nombre_usuario:clave123" | sudo chpasswd
```

## chage — Caducidad y expiración de contraseñas (`/etc/shadow`)
Modifica los atributos de caducidad de contraseñas almacenados en `/etc/shadow`. Requiere `sudo`.

* **`sudo chage -l <usuario>`**: Muestra toda la información de caducidad de la cuenta de forma legible.
* **`-m <días>`**: Duración **mínima** de la contraseña en días antes de poder volver a cambiarla.
* **`-M <días>`**: Duración **máxima** de la contraseña en días (`99999` significa que no caduca nunca).
* **`-W <días>`**: Días previos de **aviso** antes de que caduque la contraseña.
* **`-I <días>`**: Periodo de **gracia/inactividad** (días extra tras caducar la contraseña antes de bloquear la cuenta).
* **`-E <AAAA-MM-DD>`**: Fecha exacta de expiración de la cuenta.

```bash
# Ver estado de caducidad de un usuario
sudo chage -l usuario1

# Máximo 90 días, mínimo 7 días, aviso 10 días antes, 5 días de gracia y expira a fin de 2026
sudo chage -m 7 -M 90 -W 10 -I 5 -E 2026-12-31 usuario1
```

---

# 7. Variables y Programación de Scripts en Bash

## Variables en Bash (`declare`, `export`, comillas y aritmética `(( ))`)
Las variables se borran al cerrar la terminal y por defecto son locales a esa sesión.

* **Asignación (sin espacios alrededor del `=`)**: `nombre="valor"`
* **Lectura**: `$variable` o `${variable}` (obligatorio usar llaves si va pegada a más texto).
* **`declare <variable>`**: Declara una variable vacía/nula o con atributos.
* **`export <variable>`**: Hace que la variable sea de entorno (global para los procesos hijos que se lancen desde esa sesión). *Cuidado: si un proceso hijo la modifica, no cambia en las demás sesiones*.
* **Comillas dobles `""` vs simples `''`**:
  * **`"${a} mundo"`**: Bash **sí evalúa** `$a` y sustituye su valor (`Hola mundo`).
  * **`'${a} mundo'`**: Texto **100% literal**, guarda exactamente `${a} mundo` sin expandir variables.
* **Operaciones numéricas `(( ))`**: Por defecto toda variable es un *string*. Para operar con números enteros se usa doble paréntesis **`(( ))`**.

```bash
a="Hola"
a="${a} mundo increíble"    # Resultado: Hola mundo increíble

# Aritmética entera con doble paréntesis
b=3
((b = b + 7))               # Resultado: 10
((b++))                     # Incrementa en 1 (11)
```

## Estructura base de un Script, Argumentos (`$1`, `$#`, `$*` vs `$@`) y `shift`

**Reglas de oro para el examen de scripts:**
1. **Primera línea obligatoria (*Shebang*)**: `#!/bin/bash` (indica que el intérprete es Bash).
2. **Permisos y ejecución**: Dar permiso con `chmod +x archivo.sh` y ejecutar con `./archivo.sh`.
3. **Errores siempre al canal 2**: `echo "mensaje de error" >&2` (si pones `>2` sin el `&`, crearás un archivo llamado `"2"` por error).
4. **Código de retorno (`exit N`)**: Terminar con `exit 0` si todo fue bien, o `exit 1`, `exit 2`, etc. si hubo error. Después de ejecutar un script, puedes ver qué código devolvió con **`echo $?`**.

### Variables de argumentos de entrada
* **`$0`**: Nombre del propio archivo de script (`./script.sh`). No cambia nunca.
* **`$1`, `$2`, `$3`...**: Cada parámetro de entrada por orden.
* **`$#`**: Número total de argumentos recibidos.
* **`shift`**: Desplaza los argumentos una posición a la izquierda (`$1` se descarta, `$2` pasa a ser `$1`, `$3` pasa a ser `$2`, y `$#` baja en 1). A `$0` no le afecta.

### Diferencia entre `"$*"` y `"$@"`

| Variable | Cómo lo interpreta Bash | Resultado con `"Juan Carlos" "Maria del Mar"` |
| :---: | :--- | :--- |
| **`"$*"`** | Une todos los argumentos en **una sola cadena de texto gigante**, separada por espacios. | `"Juan Carlos Maria del Mar"` *(1 solo bloque)* |
| **`"$@"`** | Mantiene cada argumento como una **palabra independiente e intacta**. | `"Juan Carlos"` `"Maria del Mar"` *(2 bloques separados)* |

## while — Bucles condicionales y contadores aritméticos
Estructura: `while <condición>; do <acciones>; done`

```bash
#!/bin/bash
mensaje="hola, mundo"
k=1
while ((k<=5)); do
    echo "$k: $mensaje"
    ((k=k+1))
    # También válido: ((k+=1)) o ((k++))
done
```

## if — Condicionales, Expresiones Regulares (`=~`) y Ejemplos de Examen
* **`if (( ... )); then`**: Para comparaciones **numéricas** (`==`, `!=`, `<`, `>`, `<=`, `>=`, `&&`, `||`).
* **`if [[ ... ]]; then`**: Para evaluar **cadenas, expresiones regulares (`=~`) y comprobaciones de ficheros** (`-f` existe y es fichero regular, `-d` es directorio, `!` niega la condición).
  * > [!WARNING]
    > **¡Cuidado con los espacios!** Dentro de `[[ condición ]]` **es obligatorio dejar un espacio** después de `[[` y antes de `]]`.

### Ejemplo de Examen 1: Contar palabras en `/usr/share/dict/words` por letra inicial
*Enunciado: Recibir como argumento una única letra (mayúscula o minúscula) y mostrar cuántas palabras de `/usr/share/dict/words` comienzan por esa letra sin distinguir mayúsculas/minúsculas.*

```bash
#!/bin/bash
# 1. Comprobar que el número de argumentos ($#) es exactamente 1
if (($#!=1)); then
    echo "uso: $0 letra" >&2
    exit 1
fi

# 2. Comprobar con regex (=~) que el argumento $1 es una única letra de la A a la Z
if [[ ! $1 =~ ^[a-zA-Z]$ ]]; then
    echo "el argumento debe ser una letra" >&2
    exit 2
fi

# 3. Guardar salida del comando con $() e imprimir resultado
resultado=$(grep -i "^$1" /usr/share/dict/words | wc -l)
echo "$resultado palabras"
exit 0
```

### Ejemplo de Examen 2: Extraer 2 campos de `/etc/passwd` o de un fichero opcional
*Enunciado: Mostrar dos campos de cada línea de un fichero con formato `/etc/passwd`. Los dos primeros argumentos son los números de campo (entre 1 y 7). El tercer argumento es opcional (nombre del fichero); si no se pasa, usar `/etc/passwd`.*

```bash
#!/bin/bash
# 1. Validar que llegan entre 2 y 3 argumentos
if (($#<2 || $#>3)); then
    echo "uso: $0 campo_1 campo_2 [fichero]" >&2
    exit 1
fi

# 2. Validar que ambos campos son números enteros entre 1 y 7
if [[ ! $1 =~ ^[1-7]$ || ! $2 =~ ^[1-7]$ ]]; then
    echo "los campos deben ser enteros entre 1 y 7" >&2
    exit 2
fi

# 3. Asignar fichero del 3º argumento o /etc/passwd por defecto
if (($#==3)); then
    fichero="$3"
else
    fichero="/etc/passwd"
fi

# 4. Comprobar que el fichero existe y es un archivo regular (-f)
if [[ ! -f $fichero ]]; then
    echo "el fichero indicado no existe" >&2
    exit 3
fi

# 5. Extraer los campos solicitados con cut
cut -d: -f"$1","$2" "$fichero"
exit 0
```

## case — Selección múltiple por patrones (`case ... esac`)
Evalúa una variable contra varios patrones. Cada caso se cierra con paréntesis `)` y termina **obligatoriamente con doble punto y coma `;;`** (actúa como `break`). El comodín por defecto es `*)` y toda la estructura se cierra con **`esac`** (`case` al revés).

```bash
#!/bin/bash

case $1 in
    iniciar)
        echo "Iniciando el servidor..."
        ;;
    parar)
        echo "Deteniendo el servidor..."
        ;;
    reiniciar)
        echo "Reiniciando el servidor..."
        ;;
    *)
        echo "Opción no reconocida: '$1'" >&2
        echo "Uso: $0 {iniciar|parar|reiniciar}" >&2
        exit 1
        ;;
esac

exit 0
```

## read, exec — Leer entrada por consola, vectores (`-a`) y canales de archivo (`-u`)
Lee una línea y la reparte en variables usando el separador estándar (espacio) o el que definas en la variable **`IFS`**. Si hay más palabras que variables, la **última variable guarda todo el resto de la línea**.

* **`read -a <vector>`**: Guarda las palabras en un array/vector que empieza en el índice `0`. Para leer un elemento es **obligatorio usar llaves**: **`${var[0]}`**, `${var[1]}`.
* **`read -u <canal>` + `exec <canal><"fichero"`**: Permite abrir un archivo en un canal propio (ej. canal `3`) antes de un bucle `while` y leerlo línea a línea sin interferir con la entrada estándar (canal `0`).

```bash
# 1. Lectura en varias variables (la última recoge todo el texto sobrante)
read var1 var2 var3 resto
# Si escribes: "Esto es una línea más larga"
# $var1="Esto", $var2="es", $var3="una", $resto="línea más larga"

# 2. Lectura en un vector/array (-a)
read -a var
# Si escribes: "esto es una línea"
echo "${var[0]}"    # esto
echo "${var[1]}"    # es
echo "${var[2]}"    # una
echo "${var[3]}"    # línea

# 3. Lectura de un archivo por un canal dedicado (canal 3) con exec y read -u3
exec 3<"/etc/passwd"
while read -u 3 linea; do
    echo "Línea leída: $linea"
done
exec 3<&-           # Cierra el canal 3
```

---

# 8. Monitorización de Procesos, Prioridades y Tareas Programadas

## top, ps, pstree, pgrep — Consultar y filtrar procesos activos

### `top` (Monitor de procesos en tiempo real)
* **`top -n <X> -d <seg>`**: Ejecuta `top` durante `X` iteraciones actualizando cada `seg` segundos.
* **Teclas interactivas dentro de `top`**:
  * **`f`**: Seleccionar qué columnas/atributos mostrar, cambiar su orden y elegir por cuál ordenar.
  * **`H`**: Cambia la vista de procesos/tareas a vista de **hilos** (*threads*).

### `ps` (Instantánea de procesos)
* **`ps`**: Muestra solo los procesos de la terminal actual.
* **`ps -e`** o **`ps -A`**: Muestra todos los procesos del sistema.
* **`ps -u <usuario>`**: Muestra los procesos de un usuario concreto.
* **`ps -C <nombre>`**: Muestra los procesos cuyo nombre de comando sea exactamente ese (ideal para obtener su `PID`).
* **`ps -eo <campos> [--sort <campo>]`**: Permite elegir exactamente qué columnas mostrar y ordenarlas.
* **`ps --no-headers`**: Elimina la línea de cabecera (imprescindible al combinar con `sort` o `wc -l` para que no cuente ni ordene los títulos).
* **`ps aux`**: Muestra todos los procesos con información detallada:
  * **`USER`**: Usuario propietario del proceso.
  * **`PID`**: Identificador numérico del proceso.
  * **`%CPU` / `%MEM`**: Porcentaje de CPU y RAM utilizados.
  * **`VSZ`**: Memoria virtual asignada (en KiB).
  * **`RSS`**: Memoria física RAM residente real (en KiB).
  * **`STAT`**: Estado del proceso (`R` ejecutando, `S` dormido, `Z` zombie, etc.).
  * **`START` / `TIME`**: Hora de inicio / Tiempo total de CPU consumido.
  * **`COMMAND`**: Comando que inició el proceso.

```bash
# Elegir columnas específicas y ordenar por tamaño de memoria
ps -eo pid,comm,size --sort size

# Buscar con grep procesos en estado dormido 'S' seguidos de números en la siguiente columna
ps aux | grep -E " S +[0-9]"
```

### `pstree` y `pgrep`
* **`pstree [PID | usuario]`**: Muestra los procesos en formato **árbol** para ver las relaciones padre-hijo.
* **`pgrep <patrón>`**: Busca procesos por nombre y devuelve directamente sus `PID`. Es mejor que `ps | grep` porque **no se cuenta a sí mismo** en los resultados.

## kill, pkill, killall, jobs, fg, bg — Matar procesos y control en segundo plano
* **`kill <PID>`**: Termina el proceso con ese `PID` (`kill -9 <PID>` fuerza el cierre inmediato).
* **`pkill <patrón>`**: Elimina procesos buscando por su nombre/patrón.
* **`killall <nombre>`**: Elimina **todos** los procesos que tengan exactamente ese nombre.
* **`jobs`**: Muestra las tareas que gestiona la shell actual en segundo plano o suspendidas (les asigna un `[nº_tarea]`, que no es el PID).
* **`fg %<nº_tarea>`**: Reanuda en primer plano un proceso que habíamos pausado con `Ctrl+Z` o teníamos en segundo plano.
* **`bg %<nº_tarea>`**: Reanuda en segundo plano un proceso pausado con `Ctrl+Z`.

## nice, renice — Prioridad de procesos en la CPU
Permite dar más o menos prioridad de CPU a un proceso.
* **Fórmula interna**: `PR = 20 + nice` (o base + nice).
* **Rango de `nice`**: Va de **`-20` (máxima prioridad, más rápido)** a **`19` (mínima prioridad, más lento)**. Cuanto menor es el número, más prioritario es.
* > [!IMPORTANT]
  > Un usuario normal **solo puede bajar la prioridad** (poner números positivos `1..19`). Solo **`sudo` (`root`) puede subir la prioridad** (valores negativos `-20..-1`).

```bash
# Lanzar un comando nuevo con valor nice de prioridad
nice -n <valor_nice> <comando> [argumentos]

# Cambiar la prioridad de un proceso que YA está en ejecución (requiere su PID)
renice -n <nuevo_valor> -p <PID>
sudo renice -n -10 -p $(pgrep httpd)
```

## at, atq, atrm, batch, crontab — Tareas programadas y periódicas

### Ejecución única (`at` y `batch`)
* **`at <hora> [fecha]`**: Programa una orden para ejecutarse una sola vez en esa fecha/hora (abre prompt interactivo para escribir los comandos, cerrar con `Ctrl+D`).
* **`at -f <script.sh> <hora> [fecha]`**: Programa directamente la ejecución de un archivo de script.
* **`atq`**: Muestra la cola de tareas pendientes de `at` (`atq -q b` muestra las de `batch`).
* **`atrm <nº_job>`**: Elimina de la cola la tarea con ese número.
* **`batch`**: Igual que `at`, pero ejecuta la tarea **cuando la carga del sistema sea baja** (si ya es baja en ese momento, se lanza al instante).

```bash
at -f script.sh 22:00 10.12.26
atq
atrm 3
```

### Ejecución periódica (`crontab -e`)
Abre el editor para planificar tareas recurrentes. Cada línea tiene **5 campos de tiempo seguidos del comando** (`*` significa "cualquiera"):

```text
┌───────────── 1. Minuto (0 - 59)
│ ┌─────────── 2. Hora (0 - 23)
│ │ ┌───────── 3. Día del mes (1 - 31)
│ │ │ ┌─────── 4. Mes (1 - 12)
│ │ │ │ ┌───── 5. Día de la semana (0 - 7, donde 0 y 7 = domingo, 1 = lunes...)
│ │ │ │ │
* * * * *  /ruta/al/comando_o_script.sh
```

**Ejemplos clásicos de examen con `crontab`:**

```cron
# Los domingos a las 3:00 de la mañana
0 3 * * 0 comando

# Los domingos a las 3:00, a las 4:00 y a las 5:00 de la mañana
0 3-5 * * 0 comando

# Los domingos a las 0:00, 6:00, 12:00 y 18:00 horas (cada 6 horas)
0 */6 * * 0 comando

# Cada cuarto de hora (min 0, 15, 30 y 45), de lunes a viernes
0,15,30,45 * * * 1-5 comando

# Cada dos horas en punto, los días 1 y 5 de cada mes
0 */2 1,5 * * comando

# De enero a junio (1-6), los martes (2) en horas impares (1-23/2)
0 1-23/2 * 1-6 2 comando
```

---

# 9. Servicios (`systemd`, `systemctl`), Firewall y Recursos (`cgroups`)

## systemd, systemctl — Gestión de servicios, targets y unidades
`systemd` es el primer proceso del sistema (PID 1) y controla todos los servicios y niveles de ejecución (*targets*). Nos comunicamos con él mediante **`systemctl`**.

### Niveles de ejecución (*Targets* habituales)

| Nivel | Target de `systemd` | Descripción |
| :---: | :--- | :--- |
| **0** | **`poweroff.target`** | Apaga el sistema. |
| **1** | **`rescue.target`** | Inicia el sistema en modo rescate (monousuario). |
| **3** | **`multi-user.target`** | Modo multiusuario con interfaz de texto (consola) y servicios de red. |
| **5** | **`graphical.target`** | Inicia el sistema con entorno gráfico completo. |
| **6** | **`reboot.target`** | Reinicia el sistema. |

```bash
# Cambiar de target en la sesión actual (se olvida al reiniciar)
sudo systemctl isolate multi-user.target

# Consultar o establecer el target por defecto al arrancar
systemctl get-default
sudo systemctl set-default multi-user.target
```

### Rutas de configuración de unidades de `systemd`
1. **`/usr/lib/systemd/system`**: Ficheros con la configuración **por defecto** de los paquetes instalados (no editar directamente).
2. **`/run/systemd/system`**: Ficheros generados durante la ejecución (**temporales en RAM**, desaparecen al reiniciar).
3. **`/etc/systemd/system`**: Ficheros con la **configuración personalizada del administrador** (tienen máxima prioridad).

### Comandos `systemctl` para controlar servicios (ejemplo con `httpd`)

```bash
# Listar unidades cargadas en RAM o filtradas por tipo y estado
systemctl list-units --type=service --state=inactive
systemctl list-units --type=service --all
systemctl list-unit-files --type=service --state=enabled

# Consultar estado, propiedades o si está activo/habilitado
systemctl status httpd
systemctl show httpd
systemctl is-active httpd
systemctl is-enabled httpd

# Iniciar, detener, reiniciar o recargar configuración sin cortar servicio
sudo systemctl start httpd
sudo systemctl stop httpd
sudo systemctl restart httpd
sudo systemctl reload httpd

# Habilitar/deshabilitar en el arranque (con --now además lo arranca ya mismo)
sudo systemctl enable httpd
sudo systemctl disable httpd
sudo systemctl enable --now httpd

# IMPRESCINDIBLE tras crear o modificar archivos .service o drop-ins:
sudo systemctl daemon-reload
```

## firewall-cmd — Abrir puertos en el cortafuegos de Fedora
Para que un servidor web (`httpd`) sea accesible desde fuera, hay que permitir el servicio en el cortafuegos:

```bash
# Añadir permiso temporal (se pierde al apagar)
sudo firewall-cmd --add-service=http

# Hacer la regla permanente y recargar el cortafuegos para aplicarla
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --reload
```

## Archivos `.service` y Drop-ins de `systemd` (`[Unit]`, `[Service]`, `[Install]`)
Los archivos de servicio y *drop-ins* se dividen en 3 secciones (no es obligatorio que estén todas):
* **`[Unit]`**: ¿Qué es este servicio (`Description=`) y de quién depende o después de quién arranca (`After=`)?
* **`[Service]`**: ¿Cómo se ejecuta el programa (`Type=`, `ExecStart=`, `User=`) y cómo se comporta si falla (`Restart=`, `RestartSec=`)?
* **`[Install]`**: ¿Cuándo o en qué *target* se activa al habilitarlo (`WantedBy=`)?

```ini
# EJEMPLO 1: Drop-in para modificar solo la política de reinicio de httpd
# Ruta: /etc/systemd/system/httpd.service.d/restart-policy.conf
[Service]
Restart=on-failure
RestartSec=20
```

```ini
# EJEMPLO 2: Servicio completo personalizado desde cero
# Ruta: /etc/systemd/system/mi_servicio.service
[Unit]
Description=Servicio personalizado de monitorización del sistema
After=network.target

[Service]
Type=simple
ExecStart=/usr/local/bin/monitor_saludo.sh
Restart=on-failure
RestartSec=10
User=root

[Install]
WantedBy=multi-user.target
```
*(Recuerda ejecutar siempre `sudo systemctl daemon-reload` después de guardar).*

## cgroups, systemd-run, set-property, systemd-cgls — Limitar CPU y RAM a procesos
Los **cgroups** del kernel asignan límites de recursos (CPU, RAM) a grupos de procesos (padres e hijos).
* **`service`**: Procesos iniciados por `systemd` a partir de un archivo de unidad.
* **`scope`**: Procesos externos agrupados (creados con `systemd-run --scope`).
* **`slice`**: Contenedor/carpeta organizativa que agrupa varios *services* o *scopes*.

```bash
# 1. Lanzar un comando dentro de un scope temporal para poder limitarlo
sudo systemd-run --unit=TopTest --scope top

# 2. Aplicar límites de RAM o CPU en caliente (set-property)
# Nota: --runtime hace que el límite sea temporal; en un scope ya es temporal de por sí
sudo systemctl set-property TopTest.scope MemoryMax=0.8M
sudo systemctl set-property httpd CPUQuota=25% MemoryMax=300M

# 3. Listar unidades por tipo (service, scope o slice) y ver árbol jerárquico de cgroups
systemctl list-units --type=scope
systemd-cgls
```

---

# 10. Monitorización de Hardware y Directorio `/proc`

## uname, lscpu, free — Información de Kernel, Procesador y Memoria RAM
* **`uname -a`**: Muestra toda la información del kernel y arquitectura (consulta `/proc/version`).
* **`free -h`**: Muestra el uso de memoria RAM y Swap en formato legible (`shared` = compartida; `available` = estimación real de memoria libre disponible sin degradar el sistema).
* **`lscpu`**: Muestra los detalles de la CPU:
  * **`Architecture`**: Arquitectura del procesador (ej. `x86_64`).
  * **`Model name`**: Nombre y modelo del procesador.
  * **`CPU(s)`**: Número total de procesadores **lógicos** (hilos totales).
  * **`Core(s) per socket`**: Número de núcleos **físicos** por procesador.
  * **`Thread(s) per core`**: Número de hilos por cada núcleo físico.
  * **`Flags`**: Funcionalidades o instrucciones soportadas por la CPU.

```bash
uname -a
lscpu
free -h

# Truco para ver cuántos núcleos físicos e hilos tiene la CPU leyendo /proc/cpuinfo
# Si salen números del 0 al 5 repetidos dos veces, tiene 6 núcleos físicos de 2 hilos cada uno
more /proc/cpuinfo | grep -e "core id"
```

## `/proc/<PID>` — Investigar un proceso por dentro (`comm`, `cmdline`, `status`, `environ`, `fd`)
En `/proc/<PID>` hay una carpeta virtual por cada proceso activo con estos ficheros clave:
* **`comm`**: Contiene solo el nombre del comando que inició el proceso.
* **`cmdline`**: Contiene la línea de comandos completa con argumentos (separados internamente por el carácter nulo `\0` y sin salto de línea final).
* **`status`**: Información detallada del estado, UID, memoria e hilos del proceso.
* **`environ`**: Variables de entorno del proceso.
* **`fd/`**: Carpeta con enlaces a todos los descriptores de archivos/canales abiertos por el proceso (`0` teclado/terminal, `1` salida estándar, `2` salida de errores, `3+` archivos extra).

```bash
# Ver línea de comando limpia cambiando el separador nulo (\0) por espacios y añadiendo salto de línea
tr '\0' ' ' < /proc/1234/cmdline; echo

# Ver qué archivos o terminales tiene conectados cada canal (0, 1, 2, 3...) del proceso 1234
ls -l /proc/1234/fd
```

## vmstat, uptime, time — Carga del sistema, disco y tiempos de ejecución
* **`vmstat [opciones]`**: Estadísticas de procesos, memoria, swap, entrada/salida de disco y CPU.
  * **`-n <seg>`** (o `vmstat <seg>`): Actualiza cada `seg` segundos.
  * **`-d`**: Muestra estadísticas de **disco**.
  * **`-a`**: Muestra memoria activa e inactiva.
* **`uptime`**: Muestra en una línea: **1)** Hora actual, **2)** Tiempo encendido, **3)** Usuarios conectados, **4)** Carga media en los últimos **1, 5 y 15 minutos**.
  * **`uptime -s`**: Muestra solo la fecha y hora exacta en que se encendió el sistema.
  * **`uptime -p`**: Muestra solo el tiempo que lleva encendido en formato legible.
  * > [!WARNING]
    > **Trampa de examen sobre la carga (`load average`):** Un valor de **`1.0`** NO significa 100% de toda la máquina, sino **1 núcleo de CPU al 100%**. Si tu procesador tiene **4 núcleos**, una carga de `1.0` significa que el sistema está al **25%** de su capacidad total (el 100% sería `4.0`).
* **`time <comando>`**: Ejecuta un comando y al terminar muestra un resumen del tiempo tardado (`real` tiempo total reloj, `user` tiempo en modo usuario, `sys` tiempo en modo kernel).

---

# 11. Almacenamiento, Búsqueda (`find`), Particiones, `fstab` y LVM

## which, file, stat, dd, ln — Metadatos, inodos, bloques y enlaces
* **`which <comando>`**: Devuelve la ruta exacta del ejecutable que se lanza al escribir ese comando.
* **`file <ruta>`**: Analiza el interior de un archivo y dice qué tipo de contenido es realmente (binario ELF, texto ASCII, script, imagen, etc.).
* **`stat <archivo>`**: Muestra todos los metadatos e información del **inodo** de un fichero:
  * **Tamaño** (en bytes), **Bloques** asignados (de 512 bytes), **Bloque E/S** (tamaño para operaciones, ej. 4096), **Inode** (identificador único de metadatos en disco) y **Links** (cantidad de enlaces duros).
  * **3 Fechas clave**:
    1. **Acceso (`atime`)**: Última vez que se leyó/abrió el archivo.
    2. **Modificación (`mtime`)**: Última vez que cambió el **contenido** del archivo.
    3. **Cambio (`ctime`)**: Última vez que cambiaron sus **atributos/permisos/propietario** (o su contenido). *Nota: modificar el contenido actualiza `mtime` y `ctime`, pero cambiar un permiso con `chmod` solo actualiza `ctime`*.
  * **`stat --format "<formato>" <archivo>`**: Muestra solo los datos deseados (`%n` nombre, `%U` usuario propietario, `%s` tamaño, `%i` inodo).
* **`dd if=<origen> of=<destino> seek=<N_bloques> obs=<tamaño_bloque>`**: Crea o clona archivos/discos bloque a bloque.
* **`ln` (Enlaces duros vs simbólicos/blandos)**:
  * **`ln <original> <enlace>`** (o `ln -P`): Crea un **enlace duro** (apunta al mismo inodo en disco; aunque borres el nombre original, los datos siguen existiendo en el enlace duro).
  * **`ln -s <original> <enlace>`**: Crea un **enlace simbólico/blando** (`lrwxrwxrwx enlac2 -> ejemplo.txt`). Apunta al nombre/ruta; si borras el original, el enlace queda roto.

```bash
stat ejemplo.txt
stat --format "El fichero %n pertenece al usuario %U" ejemplo.txt

# Crear un fichero disperso de 1 GiB a partir de /dev/null
dd if=/dev/null of=ejemplo2 seek=1 obs=1G

# Crear enlace duro y enlace simbólico (-s)
ln ejemplo.txt enlac_duro
ln -s ejemplo.txt enlac_blando
```

## find — Búsqueda avanzada de archivos por atributos y ejecución (`-exec`)
Busca archivos de forma recursiva a partir de un directorio (si no se indica ruta, usa el directorio actual `.`).

```bash
find [directorio] [filtros_y_atributos] [-exec comando {} \;]
```

### Filtros principales de `find`

| Filtro | Valores / Opciones | Descripción |
| :--- | :--- | :--- |
| **`-name "patrón"`** | `"*.txt"`, `"*rc*"` | Busca por nombre usando comodines de shell (entre comillas). |
| **`-maxdepth N`** | `1`, `2`... | Limita la profundidad de subcarpetas (`-maxdepth 1` busca solo en la carpeta actual). |
| **`-type <letra>`** | `f`, `d`, `l`, `b`, `c`, `s` | Tipo: **`f`** fichero regular, **`d`** directorio, **`l`** enlace simbólico, **`b`** bloques, **`c`** caracteres, **`s`** socket. |
| **`-user` / `-group`** | `usuario1`, `1000` | Filtra por usuario propietario (nombre o UID) o por grupo. |
| **`-atime` / `-mtime`** | `-N`, `N`, `+N` | Días desde último acceso (`-atime`) o modificación (`-mtime`): **`-1`** menos de 1 día (<24h), **`1`** exactamente 1 día (24-48h), **`+1`** más de 1 día (>48h). |
| **`-size [+/-]N[U]`** | `b`, `c`, `w`, `k`, `M`, `G` | Tamaño: **`c`** bytes, **`k`** KiB, **`M`** MiB, **`G`** GiB, **`b`** bloques 512B, **`w`** 2 bytes (`+100M` mayor de 100 MiB, `-50k` menor de 50 KiB). |
| **`-perm <modo>`** | `644`, `-644`, `/644` | Permisos (octal o letras): **`644`** exactos, **`-644`** que tengan *al menos* todos esos permisos, **`/644`** que tengan *alguno* de esos permisos. |
| **`-exec cmd {} \;`** | `{}` = archivo actual | Ejecuta `cmd` sobre cada archivo encontrado. `{}` se sustituye por la ruta del archivo y **debe terminar en `\;`**. |

### Ejemplos combinados de examen con `find`

```bash
# 1. Buscar ficheros regulares .txt en el directorio actual y ejecutar 'file' sobre cada uno
find -type f -name "*.txt" -exec file {} \;

# 2. Buscar en /home ficheros regulares mayores de 100 MiB accedidos hace más de 30 días
find /home -type f -size +100M -atime +30

# 3. Buscar en todo el sistema (/) directorios del usuario1 modificados hace más de 2 días (ocultando errores de permiso)
find / -type d -user usuario1 -mtime +2 2>/dev/null

# 4. Renombrar todos los .txt del directorio actual (maxdepth 1) añadiéndoles el año actual al final (.2026)
find -maxdepth 1 -type f -name "*.txt" -exec mv {} {}.$(date +%Y) \;
```

## lsblk, parted — Ver discos y crear o borrar particiones

### `lsblk` (Esquema de discos y particiones)
* **`lsblk`**: Muestra los discos (`sda`, `sdb`...) y sus particiones (`sda1`, `sda2`...) en árbol (`RO=1` indica solo lectura *Read-Only*; `MOUNTPOINTS` indica dónde están montados).
* **`lsblk --fs [/dev/disco]`**: Muestra el tipo de sistema de ficheros (`xfs`, `ext4`, `swap`), la etiqueta y el **`UUID`** (imprescindible para `/etc/fstab`).

### `parted` (Particionar discos en modo interactivo o manual)
> [!NOTE]
> Por buenas prácticas de alineamiento, la 1ª partición se empieza en **`1MiB`**. Si la quieres de `512MiB`, terminará en **`513MiB`** (`1 + 512`). La 2ª partición empezará donde acabó la primera (`513MiB`).

```bash
# --- MODO INTERACTIVO ---
sudo parted /dev/sdb
  (parted) mklabel gpt        # Definir tabla de particiones (gpt o msdos/mbr)
  (parted) mkpart             # Asistente interactivo: pide Nombre (P1), Tipo (xfs), Inicio (1MiB), Fin (513MiB)
  (parted) print              # Ver tabla de particiones actual
  (parted) quit               # Salir

# --- MODO MANUAL DIRECTO (EN UNA LÍNEA CON -s) ---
# 1. Crear tabla de particiones GPT
sudo parted -s /dev/sdb mklabel gpt

# 2. Crear partición P1 de 512MiB (de 1MiB a 513MiB) y P2 de otros 512MiB (de 513MiB a 1025MiB)
sudo parted -s /dev/sdb mkpart P1 xfs 1MiB 513MiB
sudo parted -s /dev/sdb mkpart P2 xfs 513MiB 1025MiB

# 3. Crear partición P3 desde 1025MiB hasta el final del disco (100%)
sudo parted -s /dev/sdb mkpart P3 1025MiB 100%

# 4. Eliminar la partición número 2 del disco /dev/sdb
sudo parted /dev/sdb rm 2
```

## mkfs.xfs, mount, umount, fstab — Formatear y montar sistemas de ficheros
Crear la partición no basta; hay que **formatearla** (crear su sistema de ficheros) y **montarla** en un directorio.

* **`mkfs.xfs -L <ETIQUETA> -b size=<bytes_bloque> -i size=<bytes_inodo> /dev/particion`**: Formatea la partición en XFS con etiqueta, tamaño de bloque y tamaño de inodo personalizados.
* **`mount /dev/particion /carpeta_destino`**: Monta la partición en esa carpeta (si la carpeta ya tenía archivos, quedan ocultos temporalmente hasta que desmontes la partición).
* **`mount -o <opciones> <ruta>`**: Permite personalizar el montaje con parámetros separados por comas (por ejemplo, `remount,ro` para volver a montar en modo **solo lectura** sin desmontar).
* **`umount /dev/particion`** (o `umount /carpeta_destino`): Desmonta la partición.

```bash
# 1. Formatear /dev/sdb1 en XFS con etiqueta DATA, bloque de 2048 bytes e inodo de 1024 bytes
sudo mkfs.xfs -L DATA -b size=2048 -i size=1024 /dev/sdb1

# 2. Montar temporalmente en /mnt y desmontar
sudo mount /dev/sdb1 /mnt
sudo umount /mnt

# 3. Remontar un punto de montaje existente en modo solo lectura (ro)
sudo mount -o remount,ro /mnt/multimedia
```

### Montaje permanente al arrancar (`/etc/fstab`)
1. Obtener el **`UUID`** de la partición con **`lsblk --fs /dev/sdb1`**.
2. Crear el directorio donde se va a montar (ej. `sudo mkdir -p /datos`).
3. Editar **`/etc/fstab`** (`sudo nano /etc/fstab` o `sudo vi /etc/fstab`) y añadir una línea al final con este formato:
   ```fstab
   UUID=79a12c65-18fe-4e7e-baf8-14277b3d0c81  /datos  xfs  defaults  0  0
   ```
4. Ejecutar **`sudo mount -a`** (y `sudo systemctl daemon-reload`) para montar todo lo de `/etc/fstab` y comprobar que no hay errores de sintaxis.

## LVM (`pvcreate`, `vgcreate`, `lvcreate`, `lvextend`, `lvremove`) — Volúmenes Lógicos
LVM ensambla discos o particiones físicas en una "bolsa común" para crear particiones virtuales flexibles.

```text
Nivel 3: Volúmenes Lógicos (LV)    [Particiones virtuales donde formateas con mkfs y montas]
               ▲
Nivel 2: Grupo de Volúmenes (VG)   [Una "bolsa común" donde mezclas varios discos/PV]
               ▲
Nivel 1: Volúmenes Físicos (PV)    [Discos o particiones preparados con pvcreate]
```

### Comandos paso a paso de LVM (ejecutar como `root` o con `sudo`)

```bash
# --- NIVEL 1: VOLÚMENES FÍSICOS (PV) ---
# Inicializar discos o particiones para LVM y consultar su estado
sudo pvcreate -v /dev/sdb1 /dev/sdc1
sudo pvdisplay

# --- NIVEL 2: GRUPO DE VOLÚMENES (VG) ---
# Crear el grupo 'VG_ASO' uniendo los volúmenes físicos
sudo vgcreate -v VG_ASO /dev/sdb1 /dev/sdc1

# Añadir un nuevo disco (/dev/sdd) a un grupo que ya existe para ampliar su espacio
sudo vgextend VG_ASO /dev/sdd
sudo vgdisplay

# --- NIVEL 3: VOLÚMENES LÓGICOS (LV) ---
# Crear un volumen lógico llamado 'lv_prueba' de 300 MiB dentro del grupo VG_ASO
sudo lvcreate -v --name lv_prueba --size 300M VG_ASO

# Crear un volumen lógico en ESPEJO (RAID 1: guarda copia doble, consume el doble de espacio)
sudo lvcreate -v --name lv_espejo --size 300M --type raid1 VG_ASO
# (También válido con: --mirrors 1)

# Ampliar el tamaño de un volumen lógico existente sumándole 200 MiB más (+200M)
sudo lvextend -v --size +200M /dev/VG_ASO/lv_prueba

# Eliminar un volumen lógico
sudo lvremove /dev/VG_ASO/lv_prueba
```

### Ejemplo de salida de `lsblk` con LVM y volumen en espejo (RAID 1)
Así se visualiza un volumen lógico normal (`lvol0`) y un volumen en espejo (`lv_backup`) repartido entre dos discos (`sdb3` y `sdc1`) con sus metadatos (`_rmeta_0`/`_rmeta_1`) y réplicas de datos (`_rimage_0`/`_rimage_1`):

```text
NAME                            MAJ:MIN RM  SIZE RO TYPE MOUNTPOINTS
sdb                               8:16   0    2G  0 disk
├─sdb1                            8:17   0  512M  0 part /mnt/data
├─sdb2                            8:18   0  512M  0 part
└─sdb3                            8:19   0 1022M  0 part
  ├─VG_ASO-lvol0                252:0    0  500M  0 lvm  /mnt/multimedia
  ├─VG_ASO-lv_backup_rmeta_0    252:1    0    4M  0 lvm
  │ └─VG_ASO-lv_backup          252:5    0  500M  0 lvm  /mnt/backup
  └─VG_ASO-lv_backup_rimage_0   252:2    0  500M  0 lvm
    └─VG_ASO-lv_backup          252:5    0  500M  0 lvm  /mnt/backup
sdc                               8:32   0    2G  0 disk
└─sdc1                            8:33   0    2G  0 part
  ├─VG_ASO-lv_backup_rmeta_1    252:3    0    4M  0 lvm
  │ └─VG_ASO-lv_backup          252:5    0  500M  0 lvm  /mnt/backup
  └─VG_ASO-lv_backup_rimage_1   252:4    0  500M  0 lvm
    └─VG_ASO-lv_backup          252:5    0  500M  0 lvm  /mnt/backup
```

---

# 12. Monitorización de Discos, XFS, Swap y Cuotas de Disco

## df, du — Monitorizar espacio en disco y uso de directorios

### `df` (Espacio libre y usado de sistemas de ficheros montados)
Muestra tamaño total, espacio usado, disponible, porcentaje y punto de montaje.
* **`df -h`**: Formato legible para humanos (*human-readable*: KiB, MiB, GiB).
* **`df -i`**: Muestra el estado de los **inodos** (cuántos inodos usados y libres quedan).
* **`df -h <fichero_o_ruta>`**: Muestra la información **solo** del sistema de ficheros al que pertenece ese archivo o directorio.

### `du` (Espacio que ocupan archivos y carpetas concretas)
Muestra cuánto ocupa en disco una ruta o fichero.
* **`du -h`**: Formato legible para humanos.
* **`du -s`**: Resumen total (*summarize*) sin detallar subdirectorios.
* **`du -a`**: Muestra el tamaño de **cada elemento individual** (archivos incluidos, no solo carpetas).
* **`du -ch <ruta>`**: Añade al final una línea con el **total** acumulado.

```bash
# Ver espacio disponible en formato legible y revisar inodos libres
df -h
df -i
df -h /mnt/multimedia

# Ver resumen total de lo que ocupa un directorio o desglosar cada elemento con total final
du -sh /var/log
du -ach /mnt/multimedia
```

## xfs_info, xfs_admin, xfs_repair — Información, administración y reparación de XFS
* **`xfs_info <punto_montaje | /dev/VG/LV>`**: Muestra los parámetros detallados del sistema de ficheros XFS (tamaño de bloque, inodos, grupos de asignación, etc.).
* **`xfs_admin [opciones] </dev/dispositivo>`**: Consulta o modifica parámetros del sistema de ficheros XFS (para modificar etiqueta o UUID debe estar **desmontado**):
  * **`-l`** / **`-L <etiqueta>`**: Muestra la etiqueta (`-l`) o la **cambia** (`-L`).
  * **`-u`** / **`-U <UUID>`**: Muestra el UUID (`-u`) o lo **cambia** (`-U`).
* **`xfs_repair </dev/dispositivo>`**: Intenta reparar errores y recuperar un sistema de ficheros XFS usando las copias de seguridad de sus estructuras de control (superbloques).
  * > [!WARNING]
    > **Obligatorio desmontar primero** con `umount`. Si intentas ejecutar `xfs_repair` sobre un volumen montado, dará error.

```bash
# Consultar info técnica del volumen XFS
sudo xfs_info /dev/VG_ASO/lvol0

# Ver etiqueta actual y cambiarla (con el volumen desmontado)
sudo xfs_admin -l /dev/VG_ASO/lvol0
sudo umount /mnt/multimedia
sudo xfs_admin -L "MULTIMEDIA_NUEVA" /dev/VG_ASO/lvol0

# Reparar un volumen XFS corrupto (siempre desmontado primero)
sudo umount /mnt/multimedia
sudo xfs_repair /dev/VG_ASO/lvol0
```

## dd, tmpfs — Clonado de discos a bajo nivel y almacenamiento en RAM

### Clonado a bajo nivel con `dd` (y corrección de UUID/Etiqueta en XFS)
* **`sudo parted /dev/sdb print`**: Verifica las particiones existentes antes de copiar.
* **`sudo dd if=/dev/origen of=/dev/destino`**: Realiza una copia exacta bit a bit a bajo nivel desde `if` hacia `of`.
* > [!WARNING]
  > **Trampa al clonar particiones XFS con `dd`:** Al ser una copia idéntica, el disco clonado tendrá el **mismo UUID y la misma etiqueta (`LABEL`)** que el original, causando conflictos al montar ambos. Cámbialos siempre con `xfs_admin` y `uuidgen`.

```bash
# 1. Comprobar particiones y clonar /dev/sdb1 sobre /dev/sdb2 a bajo nivel
sudo parted /dev/sdb print
sudo dd if=/dev/sdb1 of=/dev/sdb2

# 2. Cambiar etiqueta y generar un UUID nuevo para evitar duplicados en XFS
sudo xfs_admin -L DATA_CLON /dev/sdb2
sudo xfs_admin -U $(uuidgen) /dev/sdb2
```

### Almacenamiento ultrarrápido en memoria RAM (`tmpfs`)
Cuando se necesitan datos de acceso lo más rápido posible, se monta un sistema de ficheros directamente en RAM.
* > [!CAUTION]
  > **Memoria volátil:** Al apagar o reiniciar el sistema, **toda la información almacenada en RAM se pierde**.

```bash
# Crear carpeta con permisos globales + Sticky Bit (1777) y montar sistema de ficheros en RAM
sudo mkdir /mnt/memoria
sudo chmod 1777 /mnt/memoria
sudo mount -t tmpfs tmpfs /mnt/memoria
```

## swapon, swapoff, mkswap — Gestión de memoria de intercambio (Swap)
* **`swapon`** (o `swapon --show`): Muestra todas las áreas de memoria swap activas actualmente.
* **`sudo mkswap [-L etiqueta] /dev/particion`**: Formatea/inicializa una partición como área swap lista para usarse.
* **`sudo swapon /dev/particion`**: Activa el área swap indicada.
* **`sudo swapoff /dev/particion`**: Desactiva un área swap concreta.
* **`sudo swapoff -a`**: Desactiva **todas** las áreas swap del sistema.

```bash
# 1. Preparar disco con tabla GPT y partición linux-swap
sudo parted -s /dev/sdd mklabel gpt
sudo parted -s /dev/sdd mkpart SWAP1 linux-swap 1MiB 513MiB

# 2. Formatear como swap, activar y verificar
sudo mkswap -L SWAP_EXTRA /dev/sdd1
sudo swapon /dev/sdd1
swapon --show

# 3. Desactivar un swap concreto o todos los swaps (-a)
sudo swapoff /dev/sdd1
sudo swapoff -a
```

## xfs_quota, quota — Cuotas de disco por usuario, grupo y proyecto (`fstab` y `timer`)
Permite limitar cuánto espacio en disco (bloques: `bsoft`/`bhard`) y cuántos ficheros (inodos: `isoft`/`ihard`) puede consumir un usuario, un grupo o una carpeta de proyecto en XFS.

### 1. Activación en `/etc/fstab`
Añadir las opciones de cuota deseadas en `/etc/fstab` (con `vi` o `nano`):
* **`usrquota`**: Activa cuotas por **usuario**.
* **`grpquota`**: Activa cuotas por **grupo**.
* **`prjquota`**: Activa cuotas por **proyecto** (directorios).

```fstab
# Línea de ejemplo en /etc/fstab
LABEL=MULTIMEDIA  /mnt/multimedia  xfs  defaults,usrquota,grpquota,prjquota  0  0
```

> [!IMPORTANT]
> **Desmontar y volver a montar:** Tras editar `/etc/fstab`, es obligatorio desmontar el volumen y volverlo a montar para que XFS active las cuotas (y recuerda dar permisos de escritura/`chown` a los usuarios o grupos afectados sobre la carpeta).
> ```bash
> sudo umount /mnt/multimedia
> sudo mount -a
> ```

### 2. Consultar cuotas (`quota` y `report`)
* **`quota -s`**: Un usuario normal puede consultar su propia cuota; solo `root`/`sudo` ve la de todos.
* **`sudo xfs_quota -x -c "report -h" /mnt/multimedia`**: Muestra el informe completo de cuotas de bloques en formato legible (`-h`).

### 3. Establecer límites por Usuario (`-u`) y por Grupo (`-g`)
* **`bsoft` / `bhard`**: Límite blando (avisos + periodo de gracia) y límite duro (bloqueo estricto) de **bloques/espacio**.
* **`isoft` / `ihard`**: Límite blando y límite duro de **inodos** (cantidad máxima de archivos).
* **Valor `0`**: Elimina la restricción (sin límite).

```bash
# Cuota para un usuario (-u): 100M blando, 120M duro
sudo xfs_quota -x -c "limit -u bsoft=100m bhard=120m usuario1" /mnt/multimedia

# Cuota para un grupo (-g) incluyendo límite duro de inodos (ihard)
sudo xfs_quota -x -c "limit -g bsoft=200m bhard=250m ihard=500 desarrollo" /mnt/multimedia
```

### 4. Establecer cuotas por Proyecto (`-p`) — Paso a paso
Para asignar cuotas a carpetas concretas, XFS usa **dos archivos de mapeo** (separados para que varias carpetas distintas puedan compartir el mismo ID de proyecto y su misma cuota):

1. **Crear el mapa Nombre ↔ ID** en **`/etc/projid`**:
   ```text
   miproyecto:11
   ```
2. **Crear el mapa ID ↔ Carpeta** en **`/etc/projects`**:
   ```text
   11:/mnt/multimedia/proyecto
   ```
3. **Inicializar el proyecto en XFS** (marca internamente la carpeta con el ID):
   ```bash
   sudo xfs_quota -x -c "project -s miproyecto" /mnt/multimedia
   ```
4. **Aplicar los límites de cuota** al proyecto (`-p`):
   ```bash
   sudo xfs_quota -x -c "limit -p bsoft=50m bhard=60m isoft=100 ihard=120 miproyecto" /mnt/multimedia
   ```

### 5. Activar/Desactivar cuotas y configurar el Periodo de Gracia (`timer`)
* **`enable` / `disable`**: Activa o desactiva temporalmente las cuotas indicando el tipo (`-u` usuarios, `-g` grupos, `-p` proyectos).
* **`timer [-b | -i] [-u | -g | -p] [-d] <tiempo> [nombre]`**: Ajusta cuánto tiempo dura el periodo de gracia al superar una cuota blanda (`-b` bloques, `-i` inodos, `-d` valor por defecto).

```bash
# Desactivar o volver a activar cuotas de usuario (-u) o de grupo (-g)
sudo xfs_quota -x -c "disable -u" /mnt/multimedia
sudo xfs_quota -x -c "enable -u" /mnt/multimedia

# Configurar periodo de gracia por defecto (-d) para usuarios (2 días), grupos (4 días) y proyectos (6 días)
sudo xfs_quota -x -c "timer -u -d 2d" /mnt/multimedia
sudo xfs_quota -x -c "timer -g -d 4d" /mnt/multimedia
sudo xfs_quota -x -c "timer -p -d 6d" /mnt/multimedia
```
