@echo off
cd /d "%~dp0"
set JAVA_HOME=C:\Users\Aditya Singh\.jdks\jdk-21
"%JAVA_HOME%\bin\java.exe" -cp "bin;lib\mysql-connector-java-8.0.28.jar;lib\rs2xml.jar" hotel.management.system.HotelManagementSystem
