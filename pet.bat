@echo off
chcp 65001 > nul
cls

if not exist "Pitomec_Eda" mkdir "Pitomec_Eda"
set satiety=50

:anim
cls
echo =====================================
echo Satiety: %satiety%
echo =====================================
echo.
echo (o u o)
echo - -
echo.
echo =====================================
echo Put "korm.txt" inside "Pitomec_Eda" folder!

if exist "Pitomec_Eda\korm.txt" goto eat

set /a satiety=satiety-2
if %satiety% lss 0 set satiety=0

timeout /t 10 > nul
goto anim

:eat
del "Pitomec_Eda\korm.txt"
set /a satiety=satiety+25
if %satiety% gtr 100 set satiety=100

cls
echo =====================================
echo Satiety: %satiety%
echo =====================================
echo.
echo =(o u o)=
echo [ korm ]
echo.
timeout /t 3 > nul
cls
goto anim
