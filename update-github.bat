@echo off
setlocal EnableExtensions
cd /d "%~dp0"
title Perbarui Generator Prompt LKPD MTs di GitHub
echo ============================================
echo  Perbarui file yang sudah ada di GitHub
echo ============================================
echo.

where git >nul 2>nul
if errorlevel 1 goto NOGIT
if not exist "index.template.html" goto NOTEMPLATE

set "GHUSER="
set "REPO="
if exist "github-config.txt" for /f "usebackq tokens=1,* delims==" %%A in ("github-config.txt") do call :LOADCFG "%%A" "%%B"

set "IN="
set /p IN=Username GitHub [%GHUSER%]: 
if not "%IN%"=="" set "GHUSER=%IN%"
if "%GHUSER%"=="" goto NOUSER
set "IN="
set /p IN=Nama repository yang sudah ada [%REPO%]: 
if not "%IN%"=="" set "REPO=%IN%"
if "%REPO%"=="" goto NOREPO

> "github-config.txt" echo GHUSER=%GHUSER%
>> "github-config.txt" echo REPO=%REPO%

set "GN="
for /f "delims=" %%A in ('git config user.name 2^>nul') do set "GN=%%A"
if "%GN%"=="" set /p GN=Nama untuk git commit: 
if not "%GN%"=="" git config --global user.name "%GN%"
set "GE="
for /f "delims=" %%A in ('git config user.email 2^>nul') do set "GE=%%A"
if "%GE%"=="" set /p GE=Email GitHub kamu: 
if not "%GE%"=="" git config --global user.email "%GE%"

set "SITE=https://%GHUSER%.github.io/%REPO%/"
if /i "%REPO%"=="%GHUSER%.github.io" set "SITE=https://%GHUSER%.github.io/"
set "WORK=%TEMP%\lkpd-update-%RANDOM%"

echo.
echo [1/4] Mengunduh repository yang sudah ada...
git clone "https://github.com/%GHUSER%/%REPO%.git" "%WORK%"
if errorlevel 1 goto CLONEFAIL

echo [2/4] Menyalin file baru ke repository...
robocopy "%~dp0." "%WORK%" index.template.html Mafaza_GP.png README.txt deploy-github.bat update-github.bat .nojekyll /NFL /NDL /NJH /NJS /NP >nul
if errorlevel 8 goto COPYFAIL
powershell -NoProfile -Command "$t=[IO.File]::ReadAllText($env:WORK+'\index.template.html');$t=$t.Replace('__SITE_URL__',$env:SITE);[IO.File]::WriteAllText($env:WORK+'\index.html',$t,(New-Object Text.UTF8Encoding($false)))"
if errorlevel 1 echo [PERINGATAN] Gagal menyiapkan index.html lewat PowerShell. Pratinjau WhatsApp mungkin tidak muncul.

cd /d "%WORK%"
set "BR="
for /f "delims=" %%A in ('git branch --show-current 2^>nul') do set "BR=%%A"
if "%BR%"=="" set "BR=main"

echo [3/4] Membuat commit...
git add -A
git diff --cached --quiet
if not errorlevel 1 goto NOCHANGE
git commit -m "Perbarui Generator Prompt LKPD MTs"
if errorlevel 1 goto COMMITFAIL

echo [4/4] Mengirim ke GitHub (cabang %BR%)...
git push origin %BR%
if errorlevel 1 goto PUSHFAIL

cd /d "%~dp0"
rd /s /q "%WORK%" >nul 2>nul
echo.
echo ============================================
echo  Selesai. Situs akan diperbarui dalam 1-3 menit:
echo  %SITE%
echo ============================================
echo.
echo Catatan: browser dan WhatsApp menyimpan tampilan lama.
echo Tekan Ctrl+F5 di browser. Untuk WhatsApp, kirim link dengan
echo tambahan ?v=3 di belakangnya agar pratinjau baru muncul.
echo Jika situs belum aktif: Settings ^> Pages ^> Deploy from a branch ^> %BR% ^> / (root).
pause
exit /b 0

:LOADCFG
if /i "%~1"=="GHUSER" set "GHUSER=%~2"
if /i "%~1"=="REPO" set "REPO=%~2"
exit /b 0

:NOGIT
echo [ERROR] Git belum terpasang. Unduh di https://git-scm.com/download/win
pause
exit /b 1

:NOTEMPLATE
echo [ERROR] File index.template.html tidak ditemukan.
echo Jalankan file ini dari folder hasil ekstrak zip, jangan dipisahkan dari file lainnya.
pause
exit /b 1

:NOUSER
echo Username tidak boleh kosong.
pause
exit /b 1

:NOREPO
echo Nama repository tidak boleh kosong.
pause
exit /b 1

:CLONEFAIL
echo.
echo [ERROR] Repository tidak bisa diunduh. Periksa username dan nama repository,
echo pastikan repository sudah ada, lalu login GitHub jika diminta.
pause
exit /b 1

:COPYFAIL
echo [ERROR] Gagal menyalin file ke folder sementara.
pause
exit /b 1

:NOCHANGE
cd /d "%~dp0"
rd /s /q "%WORK%" >nul 2>nul
echo.
echo Tidak ada perubahan: file di GitHub sudah sama dengan file di folder ini.
pause
exit /b 0

:COMMITFAIL
cd /d "%~dp0"
echo [ERROR] Commit gagal. Periksa nama dan email git kamu.
pause
exit /b 1

:PUSHFAIL
cd /d "%~dp0"
echo.
echo [ERROR] Gagal mengirim ke GitHub. Periksa login GitHub kamu atau hak akses ke repository.
echo File sementara disimpan di: %WORK%
pause
exit /b 1
