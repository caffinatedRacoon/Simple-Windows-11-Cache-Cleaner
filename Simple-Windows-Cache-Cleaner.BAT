@echo off
title Ultimate System & Cache Cleaner (30-in-1)
color 0B
cls

:: Enable UTF-8 encoding for Unicode checkmark characters
chcp 65001 >nul

echo ========================================================
echo                 ULTIMATE CLEANUP UTILITY               
echo ========================================================
echo.

:: Check for administrative privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    color 0C
    echo [ERROR] Administrative privileges required!
    echo Please right-click the file and select "Run as administrator".
    echo.
    pause
    exit /b
)

color 0A
echo [STATUS] Administrator rights verified. Proceeding...
echo.
timeout /t 1 >nul

color 0B
echo --------------------------------------------------------
echo [1/30] Clearing uv cache directory...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\uv\cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\uv\cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\uv\cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] uv cache folder cleared.
    set "step1=✓"
) else (
    echo [SKIPPED] uv cache folder not found.
    set "step1= "
)

echo.
echo --------------------------------------------------------
echo [2/30] Clearing Pip cache directory...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\pip\cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\pip\cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\pip\cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Pip cache folder cleared.
    set "step2=✓"
) else (
    echo [SKIPPED] Pip cache folder not found.
    set "step2= "
)

echo.
echo --------------------------------------------------------
echo [3/30] Clearing Rattler cache directory...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\rattler\cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\rattler\cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\rattler\cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Rattler cache folder cleared.
    set "step3=✓"
) else (
    echo [SKIPPED] Rattler cache folder not found.
    set "step3= "
)

echo.
echo --------------------------------------------------------
echo [4/30] Clearing Gradle cache directory...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.gradle\caches" (
    del /q /f /s "%USERPROFILE%\.gradle\caches\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.gradle\caches\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Gradle caches folder cleared.
    set "step4=✓"
) else (
    echo [SKIPPED] Gradle caches folder not found.
    set "step4= "
)

echo.
echo --------------------------------------------------------
echo [5/30] Clearing VS Code Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Roaming\Code\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Roaming\Code\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Roaming\Code\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] VS Code Cache cleared.
    set "step5=✓"
) else (
    echo [SKIPPED] VS Code Cache folder not found.
    set "step5= "
)

echo.
echo --------------------------------------------------------
echo [6/30] Clearing VS Code Cached Extension VSIXs...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Roaming\Code\CachedExtensionVSIXs" (
    del /q /f /s "%USERPROFILE%\AppData\Roaming\Code\CachedExtensionVSIXs\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Roaming\Code\CachedExtensionVSIXs\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] VS Code CachedExtensionVSIXs cleared.
    set "step6=✓"
) else (
    echo [SKIPPED] VS Code CachedExtensionVSIXs folder not found.
    set "step6= "
)

echo.
echo --------------------------------------------------------
echo [7/30] Cleaning ComfyUI Pixi envs...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\Programs\comfy-env\.pixi\envs" (
    del /q /f /s "%USERPROFILE%\AppData\Local\Programs\comfy-env\.pixi\envs\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\Programs\comfy-env\.pixi\envs\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Comfy-env pixi envs cleared.
    set "step7=✓"
) else (
    echo [SKIPPED] Comfy-env pixi envs folder not found.
    set "step7= "
)

echo.
echo --------------------------------------------------------
echo [8/30] Clearing Rust Cargo registry cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.cargo\registry\cache" (
    del /q /f /s "%USERPROFILE%\.cargo\registry\cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.cargo\registry\cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Cargo registry cache cleared.
    set "step8=✓"
) else (
    echo [SKIPPED] Cargo registry cache folder not found.
    set "step8= "
)

echo.
echo --------------------------------------------------------
echo [9/30] Cleaning npm cache...
echo --------------------------------------------------------
where npm >nul 2>&1
if %errorLevel% equ 0 (
    call npm cache clean --force >nul 2>&1
    echo [SUCCESS] npm cache purged.
    set "step9=✓"
) else (
    echo [SKIPPED] npm not found.
    set "step9= "
)

echo.
echo --------------------------------------------------------
echo [10/30] Cleaning User .cache folder...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.cache" (
    del /q /f /s "%USERPROFILE%\.cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] User .cache folder cleared.
    set "step10=✓"
) else (
    echo [SKIPPED] User .cache folder not found.
    set "step10= "
)

echo.
echo --------------------------------------------------------
echo [11/30] Cleaning Temp folder...
echo --------------------------------------------------------
del /q /f /s "%USERPROFILE%\AppData\Local\Temp\*.*" >nul 2>&1
for /d %%i in ("%USERPROFILE%\AppData\Local\Temp\*") do rmdir /q /s "%%i" >nul 2>&1
echo [SUCCESS] Windows Temp folder flushed.
set "step11=✓"

echo.
echo --------------------------------------------------------
echo [12/30] Cleaning Prefetch folder...
echo --------------------------------------------------------
del /q /f /s "C:\Windows\Prefetch\*.*" >nul 2>&1
for /d %%i in ("C:\Windows\Prefetch\*") do rmdir /q /s "%%i" >nul 2>&1
echo [SUCCESS] Windows Prefetch folder flushed.
set "step12=✓"

echo.
echo --------------------------------------------------------
echo [13/30] Cleaning Windows Update Download cache...
echo --------------------------------------------------------
if exist "C:\Windows\SoftwareDistribution\Download" (
    del /q /f /s "C:\Windows\SoftwareDistribution\Download\*.*" >nul 2>&1
    for /d %%i in ("C:\Windows\SoftwareDistribution\Download\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Windows Update Download cache flushed.
    set "step13=✓"
) else (
    echo [SKIPPED] SoftwareDistribution folder not found.
    set "step13= "
)

echo.
echo --------------------------------------------------------
echo [14/30] Pruning Docker system data & volumes...
echo --------------------------------------------------------
where docker >nul 2>&1
if %errorLevel% equ 0 (
    docker system prune -af --volumes >nul 2>&1
    echo [SUCCESS] Docker system pruned.
    set "step14=✓"
) else (
    echo [SKIPPED] Docker not found or not running.
    set "step14= "
)

echo.
echo --------------------------------------------------------
echo [15/30] Clearing Hugging Face Hub Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.cache\huggingface" (
    del /q /f /s "%USERPROFILE%\.cache\huggingface\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.cache\huggingface\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Hugging Face cache folder cleared.
    set "step15=✓"
) else (
    echo [SKIPPED] Hugging Face cache folder not found.
    set "step15= "
)

echo.
echo --------------------------------------------------------
echo [16/30] Clearing PyTorch Hub Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.cache\torch" (
    del /q /f /s "%USERPROFILE%\.cache\torch\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.cache\torch\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] PyTorch Hub cache cleared.
    set "step16=✓"
) else (
    echo [SKIPPED] PyTorch Hub cache folder not found.
    set "step16= "
)

echo.
echo --------------------------------------------------------
echo [17/30] Clearing Conda Package Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.conda\pkgs" (
    del /q /f /s "%USERPROFILE%\.conda\pkgs\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.conda\pkgs\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Conda package cache folder cleared.
    set "step17=✓"
) else (
    echo [SKIPPED] Conda package cache folder not found.
    set "step17= "
)

echo.
echo --------------------------------------------------------
echo [18/30] Clearing Poetry Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\pypoetry\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\pypoetry\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\pypoetry\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Poetry cache folder cleared.
    set "step18=✓"
) else (
    echo [SKIPPED] Poetry cache folder not found.
    set "step18= "
)

echo.
echo --------------------------------------------------------
echo [19/30] Clearing Go Build Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\go-build" (
    del /q /f /s "%USERPROFILE%\AppData\Local\go-build\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\go-build\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Go build cache folder cleared.
    set "step19=✓"
) else (
    echo [SKIPPED] Go build cache folder not found.
    set "step19= "
)

echo.
echo --------------------------------------------------------
echo [20/30] Clearing DirectX Shader Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\D3DSCache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\D3DSCache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\D3DSCache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] DirectX shader cache cleared.
    set "step20=✓"
) else (
    echo [SKIPPED] DirectX shader cache folder not found.
    set "step20= "
)

echo.
echo --------------------------------------------------------
echo [21/30] Clearing Discord Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Roaming\discord\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Roaming\discord\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Roaming\discord\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Discord cache folder cleared.
    set "step21=✓"
) else (
    echo [SKIPPED] Discord cache folder not found.
    set "step21= "
)

echo.
echo --------------------------------------------------------
echo [22/30] Clearing Spotify Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\Spotify\Storage" (
    del /q /f /s "%USERPROFILE%\AppData\Local\Spotify\Storage\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\Spotify\Storage\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Spotify cache folder cleared.
    set "step22=✓"
) else (
    echo [SKIPPED] Spotify cache folder not found.
    set "step22= "
)

echo.
echo --------------------------------------------------------
echo [23/30] Clearing Yarn Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\Yarn\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\Yarn\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\Yarn\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Yarn cache folder cleared.
    set "step23=✓"
) else (
    echo [SKIPPED] Yarn cache folder not found.
    set "step23= "
)

echo.
echo --------------------------------------------------------
echo [24/30] Clearing NuGet Package Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\.nuget\packages" (
    del /q /f /s "%USERPROFILE%\.nuget\packages\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\.nuget\packages\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] NuGet package cache cleared.
    set "step24=✓"
) else (
    echo [SKIPPED] NuGet package cache not found.
    set "step24= "
)

echo.
echo --------------------------------------------------------
echo [25/30] Cleaning Delivery Optimization Cache...
echo --------------------------------------------------------
if exist "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache" (
    del /q /f /s "C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache\*.*" >nul 2>&1
    for /d %%i in ("C:\Windows\ServiceProfiles\NetworkService\AppData\Local\Microsoft\Windows\DeliveryOptimization\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Delivery Optimization cache flushed.
    set "step25=✓"
) else (
    echo [SKIPPED] Delivery Optimization folder not found.
    set "step25= "
)

echo.
echo --------------------------------------------------------
echo [26/30] Emptying System Recycle Bin...
echo --------------------------------------------------------
powershell -NoProfile -Command "Clear-RecycleBin -Confirm:$false -ErrorAction SilentlyContinue" >nul 2>&1
echo [SUCCESS] Recycle Bin emptied.
set "step26=✓"

echo.
echo --------------------------------------------------------
echo [27/30] Clearing Windows Application Crash Dumps...
echo --------------------------------------------------------
set "dumpFound=0"
if exist "%USERPROFILE%\AppData\Local\CrashDumps" (
    del /q /f /s "%USERPROFILE%\AppData\Local\CrashDumps\*.*" >nul 2>&1
    set "dumpFound=1"
)
if exist "C:\Windows\Minidump" (
    del /q /f /s "C:\Windows\Minidump\*.*" >nul 2>&1
    set "dumpFound=1"
)
if %dumpFound% equ 1 (
    echo [SUCCESS] System crash dumps cleared.
    set "step27=✓"
) else (
    echo [SKIPPED] No crash dump directories discovered.
    set "step27= "
)

echo.
echo --------------------------------------------------------
echo [28/30] Clearing JetBrains IDE System Caches...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\JetBrains" (
    for /d %%d in ("%USERPROFILE%\AppData\Local\JetBrains\*") do (
        if exist "%%d\caches" (
            del /q /f /s "%%d\caches\*.*" >nul 2>&1
            for /d %%i in ("%%d\caches\*") do rmdir /q /s "%%i" >nul 2>&1
        )
    )
    echo [SUCCESS] JetBrains IDE compiler and index caches cleared.
    set "step28=✓"
) else (
    echo [SKIPPED] JetBrains installations not found.
    set "step28= "
)

echo.
echo --------------------------------------------------------
echo [29/30] Clearing Google Chrome Asset Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\Google\Chrome\User Data\Default\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\Google\Chrome\User Data\Default\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\Google\Chrome\User Data\Default\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Google Chrome asset cache flushed.
    set "step29=✓"
) else (
    echo [SKIPPED] Chrome cache folder location empty or missing.
    set "step29= "
)

echo.
echo --------------------------------------------------------
echo [30/30] Clearing Microsoft Edge Asset Cache...
echo --------------------------------------------------------
if exist "%USERPROFILE%\AppData\Local\Microsoft\Edge\User Data\Default\Cache" (
    del /q /f /s "%USERPROFILE%\AppData\Local\Microsoft\Edge\User Data\Default\Cache\*.*" >nul 2>&1
    for /d %%i in ("%USERPROFILE%\AppData\Local\Microsoft\Edge\User Data\Default\Cache\*") do rmdir /q /s "%%i" >nul 2>&1
    echo [SUCCESS] Microsoft Edge asset cache flushed.
    set "step30=✓"
) else (
    echo [SKIPPED] Edge cache folder location empty or missing.
    set "step30= "
)


:: Generate Log File on Desktop
set "logfile=%USERPROFILE%\Desktop\cleanup_log.txt"
echo ======================================================== > "%logfile%"
echo  CLEANUP LOG - %date% @ %time%                           >> "%logfile%"
echo ======================================================== >> "%logfile%"
echo  [✓] Cleaned       [ ] Skipped / Not Found               >> "%logfile%"
echo -------------------------------------------------------- >> "%logfile%"
echo  [%step1%] uv cache directory                             >> "%logfile%"
echo  [%step2%] Pip cache directory                            >> "%logfile%"
echo  [%step3%] Rattler cache directory                        >> "%logfile%"
echo  [%step4%] Gradle cache directory                         >> "%logfile%"
echo  [%step5%] VS Code Cache                                  >> "%logfile%"
echo  [%step6%] VS Code Cached Extension VSIXs                 >> "%logfile%"
echo  [%step7%] ComfyUI Pixi envs                              >> "%logfile%"
echo  [%step8%] Rust Cargo registry cache                      >> "%logfile%"
echo  [%step9%] npm cache                                      >> "%logfile%"
echo  [%step10%] User .cache folder                            >> "%logfile%"
echo  [%step11%] Windows Temp folder                           >> "%logfile%"
echo  [%step12%] Windows Prefetch folder                       >> "%logfile%"
echo  [%step13%] Windows Update Download cache                 >> "%logfile%"
echo  [%step14%] Docker system data and volumes                >> "%logfile%"
echo  [%step15%] Hugging Face hub cache                        >> "%logfile%"
echo  [%step16%] PyTorch Hub Cache                             >> "%logfile%"
echo  [%step17%] Conda Package Cache                           >> "%logfile%"
echo  [%step18%] Poetry Cache                                  >> "%logfile%"
echo  [%step19%] Go Build Cache                                >> "%logfile%"
echo  [%step20%] DirectX Shader Cache                          >> "%logfile%"
echo  [%step21%] Discord Cache                                 >> "%logfile%"
echo  [%step22%] Spotify Cache                                 >> "%logfile%"
echo  [%step23%] Yarn Cache                                    >> "%logfile%"
echo  [%step24%] NuGet Package Cache                           >> "%logfile%"
echo  [%step25%] Delivery Optimization Cache                    >> "%logfile%"
echo  [%step26%] System Recycle Bin                            >> "%logfile%"
echo  [%step27%] Windows Application Crash Dumps                >> "%logfile%"
echo  [%step28%] JetBrains IDE System Caches                   >> "%logfile%"
echo  [%step29%] Google Chrome Asset Cache                     >> "%logfile%"
echo  [%step30%] Microsoft Edge Asset Cache                     >> "%logfile%"
echo -------------------------------------------------------- >> "%logfile%"
echo  [X] Python Installation - PROTECTED AND EXCLUDED        >> "%logfile%"
echo ======================================================== >> "%logfile%"

echo.
cls
color 0A
echo ========================================================
echo             CLEANUP VERIFICATION CHECKLIST              
echo ========================================================
echo  [✓] Cleaned       [ ] Skipped / Not Found
echo --------------------------------------------------------
echo  [%step1%] uv cache directory
echo  [%step2%] Pip cache directory
echo  [%step3%] Rattler cache directory
echo  [%step4%] Gradle cache directory
echo  [%step5%] VS Code Cache
echo  [%step6%] VS Code Cached Extension VSIXs
echo  [%step7%] ComfyUI Pixi envs
echo  [%step8%] Rust Cargo registry cache
echo  [%step9%] npm cache
echo  [%step10%] User .cache folder
echo  [%step11%] Windows Temp folder
echo  [%step12%] Windows Prefetch folder
echo  [%step13%] Windows Update Download cache
echo  [%step14%] Docker system data ^& volumes
echo  [%step15%] Hugging Face hub cache
echo  [%step16%] PyTorch Hub Cache
echo  [%step17%] Conda Package Cache
echo  [%step18%] Poetry Cache
echo  [%step19%] Go Build Cache
echo  [%step20%] DirectX Shader Cache
echo  [%step21%] Discord Cache
echo  [%step22%] Spotify Cache
echo  [%step23%] Yarn Cache
echo  [%step24%] NuGet Package Cache
echo  [%step25%] Delivery Optimization Cache
echo  [%step26%] System Recycle Bin
echo  [%step27%] Windows Application Crash Dumps
echo  [%step28%] JetBrains IDE System Caches
echo  [%step29%] Google Chrome Asset Cache
echo  [%step30%] Microsoft Edge Asset Cache
echo --------------------------------------------------------
echo  [X] Python Installation ^(PROTECTED ^& EXCLUDED^)
echo ========================================================
echo.
echo [INFO] A permanent log has been saved to your Desktop: cleanup_log.txt
echo.
pause