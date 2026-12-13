@echo off
set "SRC=C:\Users\Nemoris\Documents\WorkingFolder"
set "DST=C:\Users\Nemoris\RepoName\content"

echo Mirroring Obsidian content to Quartz repository...
robocopy "%SRC%" "%DST%" /MIR /XD ".git" ".obsidian" ".trash"

:: Robocopy uses exit codes 0-7 for success (0 = no changes, 1 = files copied, etc.)
if %ERRORLEVEL% LSS 8 (
    echo Mirror completed successfully.
    exit /b 0
) else (
    echo Robocopy failed with exit code %ERRORLEVEL%.
    exit /b %ERRORLEVEL%
)