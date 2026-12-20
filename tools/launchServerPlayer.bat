@echo off
setlocal

pushd "%~dp0.."
set "ROOT=%CD%"

REM Launch the HEMTT server with the repository's server configuration.
hemtt.exe launch server -- "-config=%ROOT%\.hemtt\server.cfg"

REM Launch the Arma 3 clients (1 instance).
hemtt.exe launch player -i 1 -Q