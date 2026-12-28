<h1 align="center">Bloody Roar 3</h1>
<p align="center"><strong>Port por Dani · R36S</strong><br>PS2 · R9 · En pruebas · ≈ 47,5 FPS estimados</p>
<p align="center">
  <a href="https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/tag/r36s-2026-12-24"><img src="bloody-roar-3.webp" width="760" alt="DANI Beast Roar 3 · R36S Port"></a>
</p>
<p align="center">
  <a href="https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-24/bloody-roar-3-r36s.zip"><img src="https://img.shields.io/badge/Descargar_port-ZIP-c81f35?style=for-the-badge" alt="Descargar port en ZIP"></a>
  <a href="https://riosporteador124.github.io/ports-by-dani/#ports"><img src="https://img.shields.io/badge/Ports_by_Dani-Catálogo-24292f?style=for-the-badge" alt="Catálogo de Ports by Dani"></a>
</p>
<p align="center"><a href="#cómo-instalar-bloody-roar-3-en-r36s">Instalación</a> · <a href="#controles-de-bloody-roar-3">Controles</a> · <a href="#si-el-juego-no-arranca">Ayuda</a> · <a href="https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/tag/r36s-2026-12-24">Ver release</a></p>

**Sistemas compatibles según Dani** · dArkOSClone · ArkOSClone · dArkOSRE · dArkOSEN · DavOS

ZIP · 7,5 MiB

> **Necesitas tu propia copia original de Bloody Roar 3 para PS2.** Coloca la ISO de tu copia en `ports/bloodyroar3/gamedata/`. El juego y la ISO no están incluidos.

**Port probado por Dani en dArkOSRE, dArkOSClone, dArkOSEN y ArkOSClone.**

## Código del port

[Explorar el código en GitHub](src/) · [Bloody Roar 3.sh](src/Bloody%20Roar%203.sh)

El lanzador de R9 verifica la ISO, selecciona el modo de dibujo y configura la tarjeta de memoria. Los scripts de compatibilidad detectan el sistema y seleccionan las bibliotecas.

- [portcompat.sh](src/bloodyroar3/compat/portcompat.sh)
- [portlibs.sh](src/bloodyroar3/compat/portlibs.sh)

La carpeta `src/` reúne los archivos de código disponibles en el paquete de distribución. Es una publicación parcial. Faltan componentes para recompilar el port completo desde cero. Para jugar, descarga el ZIP de [Releases](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/latest) y usa tu propia copia del juego.

## Novedades de R9

- Dibujo adaptativo activado de serie. En escenas exigentes, el motor reduce el trabajo de los cuadros intermedios que no llegan a la pantalla para mantener el ritmo del combate.
- Puedes elegir que se dibujen todos los cuadros. Cierra el juego, crea un archivo vacío llamado `dibujar_todo.txt` en ports/bloodyroar3/ y vuelve a abrirlo. Para recuperar el modo adaptativo, borra ese archivo y reinicia el juego.
- El lanzador conserva los perfiles de energía de la consola. El contador de FPS empieza oculto en cada sesión. Pulsa R3 para verlo.
- La revisión R9 (a041fdab) usa SDL2 y OpenGL ES 3 en Linux ARM64. Incluye la recompilación estática del ejecutable y de 68 programas vectoriales de PS2, 60 de VU1 y 8 de VU0.
- El ZIP ocupa 7,5 MiB, frente a los 21,3 MiB de la versión anterior.

## Actualizar sin perder partidas

1. Sal con Select + Start y guarda una copia de bloodyroar3/gamedata/ y bloodyroar3/state/ en tu PC. La tarjeta de memoria está en state/br3.ps2.
2. Extrae el nuevo ZIP dentro de ports/. Combina las carpetas y reemplaza los archivos del port. Conserva tu ISO y tus partidas.
3. Abre Bloody Roar 3 desde Ports. Si la ISO sigue intacta, el lanzador reutiliza la verificación anterior.

## Rendimiento en R36S

El objetivo NTSC es mantener la simulación a 59,94 pasos por segundo. R3 muestra los fotogramas que llegan a la pantalla. En las pruebas anteriores de Dani se registraron 45–50 FPS en combate. El rendimiento puede variar y puede haber cortes de audio.

## ISO necesaria

| Edición | Tamaño exacto de la ISO | Carpeta de destino |
| --- | ---: | --- |
| Español Latino v1.0 NTSC · `SLUS_202.12` | 585 076 736 bytes | `bloodyroar3/gamedata/` |

Versión experimental. Se omiten los vídeos de inicio. Durante los combates puede haber ralentizaciones, cortes de audio o errores gráficos.

Port de PS2 por Dani para Linux ARM64 con SDL2 y OpenGL ES 3. El lanzador verifica la ISO directamente, sin conversión.

## Cómo instalar Bloody Roar 3 en R36S

1. Descarga [bloody-roar-3-r36s.zip](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-24/bloody-roar-3-r36s.zip) y extrae su contenido en la carpeta `ports` de tu microSD. Usa la carpeta donde ya tienes tus otros ports.
2. Comprueba que `Bloody Roar 3.sh` y la carpeta `bloodyroar3/` estén directamente dentro de `ports/`. Si al descomprimir se creó una carpeta adicional, mueve ambos elementos un nivel arriba.
3. Copia **una sola ISO** de la edición `SLUS_202.12` en `ports/bloodyroar3/gamedata/`. Usa la ISO de Español Latino v1.0 NTSC. No necesitas archivos BIN/CUE.
4. Expulsa la microSD de forma segura, colócala en la consola apagada y enciéndela.
5. Entra en **Ports → Bloody Roar 3**. Espera a que el lanzador verifique la ISO. El juego se inicia directamente, sin conversión.

### Ejemplo de ubicación de los archivos

```text
ports/Bloody Roar 3.sh
ports/bloodyroar3/gamedata/bloodyroar3.iso
```

El nombre de la ISO es solo un ejemplo. Conserva el resto de los archivos extraídos del ZIP.

## Controles de Bloody Roar 3

### Atajos en R36S

- **Cruceta o stick izquierdo** para moverte.
- **R3** para mostrar u ocultar los FPS.
- **Select + Start** para salir.

### Acciones del juego

Los símbolos corresponden al [mando original de PS2](https://www.videogamemanual.com/PS2/Bloody%20Roar%203%20%28USA%29.pdf). La asignación de los botones A, B, X e Y de la R36S puede variar según el perfil de controles.

| Botón PS2 | Acción |
| --- | --- |
| □ | Puñetazo |
| × | Patada |
| ○ | Transformación o ataque de bestia |
| R1 | Guardia fuerte |
| Start | Iniciar o pausar |

## Partidas guardadas

Antes de actualizar, guarda una copia de la carpeta `state/` del juego. Las partidas se almacenan en `state/br3.ps2`.

## Si el juego no arranca

Consulta `logs/ports.log` dentro de la carpeta del juego. Comprueba el tamaño y el SHA-256 de la ISO con `VERSION REQUERIDA.txt`. Para comprobar el ZIP descargado, usa [SHA256SUMS.txt](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-24/SHA256SUMS.txt).

Los créditos y avisos de terceros se encuentran en `compat/THIRD_PARTY.md`, `compat/COPYING.txt` y `compat/PS2-RUNTIME-LICENSE.txt` dentro del paquete.

## Créditos y licencias

Port para Linux ARM por **Dani**. Los derechos del juego y sus recursos corresponden a sus autores. Cada componente de terceros conserva su licencia. Consulta los avisos incluidos en la descarga.
