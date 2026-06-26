@echo off
:: Check for Admin Permissions (Required to register extensions)
net session >nul 2>&1
if %errorLevel% == 0 (
    echo [SUCCESS] Admin permissions confirmed. Registering .xl extension...
    
    :: Associate .xl with a custom system file type
    assoc .xl=SST_XL_Document
    
    :: Tell Windows to open this file type using Notepad
    ftype SST_XL_Document="C:\Windows\System32\notepad.exe" "%%1"
    
    echo [SUCCESS] .xl is now a real Windows file extension.
    pause
) else (
    echo [ERROR] Right-click this setup_extension.cmd file and choose 'Run as administrator'.
    pause
)