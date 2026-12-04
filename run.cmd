@echo off
setlocal
pushd "%~dp0"
if not exist "target\snake-javafx.jar" (
  echo Build first with mvnw.cmd clean verify
  popd
  exit /b 1
)
if defined JAVA_HOME (set "SNAKE_JAVA=%JAVA_HOME%\bin\java.exe") else (set "SNAKE_JAVA=java")
"%SNAKE_JAVA%" --enable-native-access=ALL-UNNAMED -jar "target\snake-javafx.jar" %*
set "SNAKE_RESULT=%ERRORLEVEL%"
popd
exit /b %SNAKE_RESULT%
