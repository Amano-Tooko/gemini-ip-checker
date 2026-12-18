@echo off
rem Build the standalone windowed exe (dist\gemini-ip-checker.exe).
rem Needs PyInstaller in the Python on PATH:  pip install pyinstaller
rem Run from the repository root.
if not exist build mkdir build
rem Use %~dp0 absolute paths: with --specpath build, relative paths like packaging\icon.ico
rem would otherwise resolve inside build\ and fail with FileNotFoundError.
python -m PyInstaller --noconfirm --clean --onefile --windowed ^
  --name gemini-ip-checker ^
  --icon "%~dp0packaging\icon.ico" ^
  --version-file "%~dp0packaging\version_info.txt" ^
  --distpath "%~dp0dist" --workpath "%~dp0build\work" --specpath "%~dp0build" ^
  "%~dp0gemini_ip_gui.py"
echo.
echo Done: dist\gemini-ip-checker.exe
