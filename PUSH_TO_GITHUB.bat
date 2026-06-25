@echo off
chcp 65001 >nul
title Push lên GitHub — sachbanhang
color 0A

echo.
echo ============================================
echo  PUSH CODE LEN GITHUB
echo  Repo: hoanglo123/sachbanhang
echo ============================================
echo.

cd /d "d:\NHÀ TÔI"

echo [1/3] Kiem tra git...
git status
echo.

echo [2/3] Them file moi (neu co)...
git add -A
git commit -m "Update website" 2>nul || echo (Khong co file moi de commit)
echo.

echo [3/3] Dang push len GitHub...
echo.
echo >>> Trinh duyet se mo de xac thuc tai khoan hoanglo123
echo >>> Dang nhap GitHub roi bam "Authorize" la xong!
echo.

git push -u origin main

echo.
if %ERRORLEVEL% EQU 0 (
    color 0A
    echo ============================================
    echo  THANH CONG! Website da len GitHub!
    echo  https://github.com/hoanglo123/sachbanhang
    echo ============================================
    echo.
    echo Bat GitHub Pages tai:
    echo Settings ^> Pages ^> Branch: main ^> Save
    echo.
    start "" "https://github.com/hoanglo123/sachbanhang"
) else (
    color 0C
    echo ============================================
    echo  CO LOI! Kiem tra lai:
    echo  - Da dang nhap dung tai khoan hoanglo123?
    echo  - Repo sachbanhang da duoc tao chua?
    echo ============================================
)

echo.
pause
