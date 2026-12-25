#!/usr/bin/env bash
set -euo pipefail
export PM_SCRIPTNAME="${PM_SCRIPTNAME:-${0##*/}}"
here=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd -P)
real=$(readlink -f -- "$0" 2>/dev/null || printf '%s' "$0")
root=
for base in "$here" "$(dirname -- "$real")" "${HM_PORTS_DIR:-}" "${PORTS_DIR:-}" "${GAMEDIR:-}" "${EMU_DIR:-}" "/${directory:-}" "${ROM_DIR:-}" /roms2 /roms /opt/roms /userdata/roms /storage/roms /storage/roms2 /mnt/mmc/Roms /mnt/SDCARD/Roms /mnt/SDCARD/Data /mnt/union/ROMS /mnt/usb/roms; do
 [[ -n $base ]] || continue
 for candidate in "$base/bloodyroar3" "$base/.ports/bloodyroar3" "$base/ports/bloodyroar3" "$base/Ports/bloodyroar3" "$base/PORTS/bloodyroar3" "$base/PORTS (PORTS)/bloodyroar3" "$base/../bloodyroar3" "$base";do
  if [[ -f "$candidate/br3" && -r "$candidate/compat/portcompat.sh" ]];then root=$(CDPATH= cd -- "$candidate" && pwd -P); break 2; fi
 done
done
[[ -n $root ]] || { echo 'Falta la carpeta bloodyroar3' >&2;exit 2; }
cd -- "$root"
mkdir -p logs state
exec >logs/ports.log 2>&1
echo 'Bloody Roar 3 - SLUS_202.12 - Linux ARM64'
[[ $(uname -m) == aarch64 ]] || { echo 'Se necesita ARM64'; exit 2; }
source "$root/compat/portcompat.sh"
portcompat_detect
portcompat_load_control N
portcompat_controls /opt/inttools/gamecontrollerdb.txt
portcompat_apply_backends
if declare -F pm_gptokeyb_finish >/dev/null; then pm_gptokeyb_finish(){ :; }; fi
trap 'portcompat_finish || true' EXIT
if [[ -z ${PULSE_SERVER:-} && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pulse/native && ! -S ${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/pipewire-0 ]];then export SDL_AUDIODRIVER=${SDL_AUDIODRIVER:-alsa};fi
export SDL_RENDER_DRIVER=opengles2 SDL_NO_SIGNAL_HANDLERS=1
shopt -s nullglob nocaseglob
isos=("$root"/gamedata/*.iso)
shopt -u nocaseglob nullglob
if (( ${#isos[@]}!=1 ));then echo 'Coloca una sola ISO compatible en gamedata. Consulta VERSION REQUERIDA.txt.';exit 4;fi
disc=${isos[0]}
test "$(stat -c %s "$disc")" = 585076736 || { echo 'Tamaño de la ISO incorrecto.';exit 4; }
stamp=$(stat -c '%s %y %z' "$disc")
expected=8158d2fc907f521cd244caa713aff9c4af0f07a5c44da52381c7f9aae8fb39ce
if [[ ! -s state/iso.ok || $(cat state/iso.ok) != "$expected $stamp" ]];then
 echo 'Verificando el disco por primera vez.'
 digest=$(sha256sum <"$disc")
 [[ ${digest%% *} == "$expected" ]] || { echo 'La ISO no corresponde a la versión requerida.'; exit 5; }
 echo "$expected $stamp" >state/iso.tmp
 mv -f -- state/iso.tmp state/iso.ok
fi
chmod +x "$root/br3" 2>/dev/null || true
portcompat_before_exec "$root/br3"
source "$root/compat/portlibs.sh"
portlibs_select "$root" "$root/br3"
ulimit -c 0
ulimit -s 16384 || :
unset CSS_PROFILE PS2_TIME PS2_TRACE_DISPLAY PS2_TRACE_DRAWS PS2_VU_RECORD PS2_VU0_RECORD PS2_QUEUE_STATS PS2_WAIT_STATS CSS_SINGLE_THREAD BR3_DIAG BR3_OPAQUE_SORT BR3_FAST_EE BR3_MULTI_TEX BR3_CUT_DEFER BR3_MULTI16 BR3_FAST_VERTS BR3_FAST_VU
export CSS_HANDHELD=1 PS2_GS=cpu
if [[ -z ${BR3_SOFTWARE:-} ]];then export CSS_GL=1;else unset CSS_GL;fi
# Keep audio, input, and the simulation advancing even on expensive fields.
if [[ -e "$root/dibujar_todo.txt" ]];then export PORT_FULL_DRAW=1;else unset PORT_FULL_DRAW;fi
cd "$root/state"
"${PORTLIBS_RUN[@]}" --disc "$disc" --ntsc --game-dir "$root/state" --quick-dir "$root/state" --memcard "$root/state/br3.ps2" --no-record
