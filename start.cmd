@echo off
powershell -NoProfile -Command "Start-Process powershell -WindowStyle Hidden -ArgumentList '-NoProfile','-ExecutionPolicy','Bypass','-File','%~dp0oto_onay.ps1'"
echo Started. Log: %TEMP%ntigravity_oto_onay.log
