@echo off
setlocal
pushd "%~dp0"
if not exist "target\snake-javafx.jar" (
  echo Build first with mvnw.cmd clean verify
  popd
  exit /b 1
)
set "SNAKE_DOC_DIR=target\generated-api-%RANDOM%-%RANDOM%"
if defined JAVA_HOME (set "SNAKE_JAVADOC=%JAVA_HOME%\bin\javadoc.exe") else (set "SNAKE_JAVADOC=javadoc")
"%SNAKE_JAVADOC%" -encoding UTF-8 -Xdoclint:all,-missing -d "%SNAKE_DOC_DIR%" -classpath target\snake-javafx.jar -sourcepath src\main\java -subpackages com.comp2042
if errorlevel 1 (
  popd
  exit /b 1
)
xcopy "%SNAKE_DOC_DIR%\*" "Javadoc\" /E /I /Y >nul
popd
