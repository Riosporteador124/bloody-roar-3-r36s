# Bloody Roar 3 · R36S

![DANI Beast Roar 3 · R36S Port](bloody-roar-3.webp)

**[Descargar Bloody Roar 3 · 21,3 MiB](bloody-roar-3-r36s.zip?raw=true)**

| Edición | Tamaño exacto de la ISO | Carpeta de destino |
| --- | ---: | --- |
| Español Latino v1.0 NTSC · `SLUS_202.12` | 585 076 736 bytes | `bloodyroar3/gamedata/` |

Versión experimental. Se omiten los vídeos de inicio. Durante los combates puede haber ralentizaciones, cortes de audio o errores gráficos.

Adaptador de PS2 por Dani para Linux ARM64 con SDL2 y OpenGL ES. Necesitas tu propia ISO compatible. El ZIP no incluye la ISO ni un conversor.

## Instalación desde cero

1. Descarga el ZIP del adaptador y extráelo en la carpeta de **Ports** de la consola. El archivo `.sh` y la carpeta del juego deben quedar juntos.
2. Copia una sola ISO compatible en la carpeta indicada arriba.
3. Abre el juego desde **Ports**. Espera a que termine la verificación automática del primer arranque.

## Controles y partidas

- **Cruceta o stick izquierdo** para moverte.
- **R3** para mostrar u ocultar los FPS.
- **Select + Start** para salir.

Antes de actualizar, guarda una copia de la carpeta `state/` del juego. Las partidas se almacenan en `state/br3.ps2`.

## Si el juego no arranca

Consulta `logs/ports.log` dentro de la carpeta del juego. Comprueba el tamaño y el SHA-256 de la ISO con `VERSION REQUERIDA.txt`. Para comprobar el ZIP descargado, usa [SHA256SUMS.txt](SHA256SUMS.txt).

Los créditos y avisos de terceros se encuentran en `compat/THIRD_PARTY.md`, `compat/COPYING.txt` y `compat/PS2-RUNTIME-LICENSE.txt` dentro de el paquete.
