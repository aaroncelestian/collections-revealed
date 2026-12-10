@echo off
cd /d "%~dp0"
set URL=http://127.0.0.1:4173/

set CHROME=
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set CHROME=%ProgramFiles%\Google\Chrome\Application\chrome.exe
if exist "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe" set CHROME=%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe

where py >nul 2>&1 && set PY=py -3&& goto serve
where python >nul 2>&1 && set PY=python&& goto serve
goto noserver

:serve
if defined CHROME (
  start "" "%CHROME%" --app=%URL%
) else (
  start "" %URL%
)
%PY% -m http.server 4173 --bind 127.0.0.1
goto :eof

:noserver
if defined CHROME (
  start "" "%CHROME%" "%~dp0index.html"
) else (
  start "" "%~dp0index.html"
)
