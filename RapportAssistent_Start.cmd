@echo off
rem CldSCS 20261114 - Starts RapportAssistent.html in the app mode of Edge or Chrome with an own
rem profile folder per browser: no extensions, no sync, no account of the normal profile (D-039).
rem Use: RapportAssistent_Start.cmd [edge|chrome]   without a parameter a menu asks for the browser.
setlocal

set "HTML=%~dp0RapportAssistent.html"
if not exist "%HTML%" (
  echo RapportAssistent.html nicht gefunden:
  echo %HTML%
  pause
  exit /b 1
)
rem file URL with forward slashes; the browser encodes spaces itself
set "URL=file:///%HTML:\=/%"

set "SEL=%~1"
if /i "%SEL%"=="edge" goto edge
if /i "%SEL%"=="chrome" goto chrome

echo RapportAssistent starten
echo   1 = Microsoft Edge
echo   2 = Google Chrome
choice /c 12 /n /m "Browser waehlen (1 oder 2): "
if errorlevel 2 goto chrome
goto edge

:edge
set "NAME=Microsoft Edge"
set "EXE="
for %%P in ("%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe") do (
  if not defined EXE if exist %%P set "EXE=%%~P"
)
set "PROFILE=%LOCALAPPDATA%\RapportAssistent\Edge"
goto start

:chrome
set "NAME=Google Chrome"
set "EXE="
for %%P in ("%ProgramFiles%\Google\Chrome\Application\chrome.exe" "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" "%LOCALAPPDATA%\Google\Chrome\Application\chrome.exe") do (
  if not defined EXE if exist %%P set "EXE=%%~P"
)
set "PROFILE=%LOCALAPPDATA%\RapportAssistent\Chrome"
goto start

:start
if not defined EXE (
  echo %NAME% wurde auf diesem PC nicht gefunden.
  pause
  exit /b 1
)
start "" "%EXE%" --app="%URL%" --user-data-dir="%PROFILE%" --no-first-run --no-default-browser-check --disable-extensions --disable-sync
endlocal
