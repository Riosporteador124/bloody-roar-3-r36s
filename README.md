# Bloody Roar 3 · R36S

![DANI Beast Roar 3 · R36S Port](bloody-roar-3.webp)

**[Descargar Bloody Roar 3 · 21,3 MiB](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-23/bloody-roar-3-r36s.zip)**

> **Necesitas tu propia copia original de Bloody Roar 3 para PS2.** Coloca la ISO de tu copia en `ports/bloodyroar3/gamedata/`. El juego y la ISO no están incluidos.

[Ver el lanzamiento en GitHub Releases](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/tag/r36s-2026-12-23)

## Rendimiento en R36S

El combate corre fluido a **45–50 FPS**, según las pruebas de Dani en R36S. El rendimiento puede variar según la escena.

## ISO necesaria

| Edición | Tamaño exacto de la ISO | Carpeta de destino |
| --- | ---: | --- |
| Español Latino v1.0 NTSC · `SLUS_202.12` | 585 076 736 bytes | `bloodyroar3/gamedata/` |

Versión experimental. Se omiten los vídeos de inicio. Durante los combates puede haber ralentizaciones, cortes de audio o errores gráficos.

Adaptador de PS2 por Dani para Linux ARM64 con SDL2 y OpenGL ES. El lanzador verifica la ISO directamente, sin conversión.

## Cómo instalar Bloody Roar 3 en R36S

1. Descarga [bloody-roar-3-r36s.zip](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-23/bloody-roar-3-r36s.zip) y extrae su contenido en la carpeta `ports` de tu microSD. Usa la carpeta donde ya tienes tus otros ports.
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

Consulta `logs/ports.log` dentro de la carpeta del juego. Comprueba el tamaño y el SHA-256 de la ISO con `VERSION REQUERIDA.txt`. Para comprobar el ZIP descargado, usa [SHA256SUMS.txt](https://github.com/Riosporteador124/bloody-roar-3-r36s/releases/download/r36s-2026-12-23/SHA256SUMS.txt).

Los créditos y avisos de terceros se encuentran en `compat/THIRD_PARTY.md`, `compat/COPYING.txt` y `compat/PS2-RUNTIME-LICENSE.txt` dentro del paquete.
