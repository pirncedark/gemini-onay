@echo off
powershell -NoProfile -Command "Stop-Process -Id (Get-Content $env:TEMPg_oto_onay.pid) -Force"
echo Stopped.
