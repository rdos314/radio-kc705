@echo off

echo "Building Driver"
ide2make -p driver/anio 1>nul
wmake -f driver/anio.mk -h -e 1>nul

echo "Building Ana"
ide2make -p ana/ana 1>nul
wmake -f ana/ana.mk -h -e 1>nul

echo "Building Image"
cd bsp
\rdos\apps\cfg2bin\win32\cfg2bin rdos
cd ..
