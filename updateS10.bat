@echo off
SET /P FwFilePath="Enter firmware file path: "
SET /P Serial1="Enter serial 1: "
SET /P Serial2="Enter serial 2: "
SET /P Serial3="Enter serial 3: "
SET /P Serial4="Enter serial 4: "

PUSHD C:\IntrospectRepo\DV1600\sw\Pinetree\trunk\SvtPython

IF "%Serial1%"=="" (
    ECHO Serial1 is empty, skipping firmware update.
) ELSE (
    start cmd /K py -3.12 tools\firmware\firmwareUpdater.py --formFactor SV7C_12C80G --firmwareFilePath %FwFilePath% --targetFtdiSerialNum %Serial1% --force
)

IF "%Serial2%"=="" (
    ECHO Serial2 is empty, skipping firmware update.
) ELSE (
    start cmd /K py -3.12 tools\firmware\firmwareUpdater.py --formFactor SV7C_12C80G --firmwareFilePath %FwFilePath% --targetFtdiSerialNum %Serial2% --force
)

IF "%Serial3%"=="" (
    ECHO Serial3 is empty, skipping firmware update.
) ELSE (
    start cmd /K py -3.12 tools\firmware\firmwareUpdater.py --formFactor SV7C_12C80G --firmwareFilePath %FwFilePath% --targetFtdiSerialNum %Serial3% --force
)

IF "%Serial4%"=="" (
    ECHO Serial4 is empty, skipping firmware update.
) ELSE (
    start cmd /K py -3.12 tools\firmware\firmwareUpdater.py --formFactor SV7C_12C80G --firmwareFilePath %FwFilePath% --targetFtdiSerialNum %Serial4% --force
)

POPD

pause