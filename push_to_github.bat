@echo off
chcp 65001 > nul
cd /d "%~dp0"
echo ============================================================
echo   DAY DU LIEU TOAN CO HIEN LEN GITHUB (TOAN12_HCD)
echo ============================================================
echo.
echo Dang mo cua so xac thuc GitHub va day code len nhanh main...
echo (Neu trinh duyet mo trang dang nhap GitHub, hay bam Authorize)
echo.
git -c credential.guiprompt=true -c credential.github.authmodes=browser push -u origin main
if %errorlevel% equ 0 (
    echo.
    echo ============================================================
    echo   DAY DU LIEU THANH CONG!
    echo   Dang mo trang cai dat GitHub Pages de ban bat Web...
    echo   Chon: Branch = main, Folder = /(root) -> Bam Save
    echo   Link Web sau khi bat: https://pth0806.github.io/TOAN12_HCD/
    echo ============================================================
    start "" "https://github.com/PTH0806/TOAN12_HCD/settings/pages"
) else (
    echo.
    echo [LOI] Chua day duoc du lieu. Hay kiem tra ket noi mang hoac dang nhap lai GitHub.
)
echo.
pause
