@echo off
setlocal enabledelayedexpansion
set n=10
if not "%1"=="" set n=%1
set file=%2
if "%file%"=="" set file=-
if "%file%"=="-" (
    for /l %%i in (1,1,%n%) do (
        set /p line=
        if defined line echo(!line!
    )
) else (
    set count=0
    for /f "tokens=* delims=" %%a in (%file%) do (
        if !count! lss %n% (
            echo(%%a
            set /a count+=1
        )
    )
)
