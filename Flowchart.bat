@echo off
REM === Configurable variables ===
set XML_FILE=DMC-FLWCHRT-A-00-00-00-00A-420A-D_EN-CA.XML
set XSL_FILE=flowchart.xsl
set DOT_FILE=car_troubleshooting.dot
set CLEAN_DOT=car_troubleshooting_nobom.dot
set SVG_FILE=car_troubleshooting.svg

echo [1/3] Generating DOT file from XML using XSLT...
xsltproc %XSL_FILE% %XML_FILE% > %DOT_FILE%

echo [2/3] Removing UTF-8 BOM from DOT file...
powershell -Command "Get-Content '%DOT_FILE%' | Set-Content -Encoding ascii '%CLEAN_DOT%'"

echo [3/3] Converting DOT to SVG using Graphviz...
dot -Tsvg %CLEAN_DOT% -o %SVG_FILE%

echo Done! SVG generated: %SVG_FILE%
pause
