#!/usr/bin/env bash

if [ "$#" -ne 3 ]; then
    echo "Generate device-tree and system-device-tree from an XSA file"
    echo "Usage: $0 <vivado_exported.xsa> <./output/directory/> <zynqmp|zynq>"
    exit 1
fi

if [[ -z "${XILINX_VIVADO}" ]]; then
    echo "XILINX_VIVADO env variable not set, source Vivado/.settings64.sh first"
    exit 1
fi
xsa="$1"
outDir="$2"
platform="$3"

if [[ "$platform" != "zynqmp" && "$platform" != "zynq" ]]; then
    echo "Platform must be either zynq or zynqmp"
    exit 1
fi

if [ "$platform" = "zynqmp" ]; then
    lopperLop="-i lop-a53-imux.dts"
    cpu="psu_cortexa53_0"
else
    lopperLop=""
    cpu="ps7_cortexa9_0"
fi

set -ex

echo "Generating system device tree"
mkdir -p "$outDir/sdt"
sdtgen -xsa "${xsa}" -dir "$outDir/sdt"

echo "Generating Linux device tree"
mkdir -p "$outDir/dt"

export LOPPER_DTC_FLAGS="-b 0 -@"

lopper \
  -O "$outDir/dt" \
  "${lopperLop}" \
  -f \
  --enhanced \
  "$outDir/sdt/system-top.dts" \
  system.dts \
  -- gen_domain_dts "${cpu}" linux_dt
