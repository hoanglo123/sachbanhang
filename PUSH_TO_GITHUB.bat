@echo off
chcp 65001 >nul
title Push GitHub
color 0B

echo.
echo  Dang chuan bi push len GitHub...
echo  Repo: github.com/hoanglo123/sachbanhang
echo.

cd /d "d:\NHÀ TÔI"

:: Dung wincred de mo browser login
git config --local credential.helper wincred

:: Add va commit neu co file moi
git add -A >nul 2>&1
git commit -m "Update" >nul 2>&1

echo  Dang push... (Trinh duyet se tu mo de ban dang nhap)
echo.

git push origin main

if %ERRORLEVEL% EQU 0 (
    color 0A
    echo.
    echo  *** THANH CONG ***
    echo  Website da len: github.com/hoanglo123/sachbanhang
    echo.
    echo  Bat GitHub Pages (xem website truc tiep):
    echo  Vao repo > Settings > Pages > Branch main > Save
    echo.
    start "" "https://github.com/hoanglo123/sachbanhang/settings/pages"
) else (
    color 0C
    echo.
    echo  Loi: Dang nhap GitHub bang tai khoan hoanglo123
    echo  Chay lai file nay sau khi dang nhap.
    echo.
    start "" "https://github.com/login"
)

pause
