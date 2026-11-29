@echo off
cd /d "%~dp0backend"
javac -cp ".;lib/*" *.java
java -cp ".;lib/*" SkillServer
pause