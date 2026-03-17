@echo off

REM  ----- Find form factor from test procedure -----
setlocal enabledelayedexpansion
set "SearchString=# Form factor:"
set "InputFile=Params\testProcedure.py"
set "FormFactorLine="

REM Use FOR /F with FINDSTR to capture the output
for /f "tokens=*" %%i in ('FINDSTR /C:"%SearchString%" "%InputFile%"') do (
    set "FormFactorLine=%%i"
    goto :break REM break on first occurrence
)

:break
REM Check if the text was found and display the result
if defined FormFactorLine (
    @REM echo Form factor line: !FormFactorLine!

    set FormFactorLine="# Form factor: SV7C_12C80G"
    FOR /F "tokens=4" %%a in ("%FormFactorLine%") do (
        @REM echo Token 4: %%a
        set FormFactor=%%a
    )
    echo Form factor: !FormFactor!

) else (
    echo Form factor line "%SearchString%" not found in %InputFile%
)
REM  ------------------------------------------------

start cmd /K py -3.12 C:\IntrospectRepo\DV1600\sw\Pinetree\trunk\SvtPython\runSvtTest.py . --formFactor %FormFactor% --disableCompatibilityCheck