@echo off
echo Running Flutter App... > log.txt
echo Running flutter pub get... >> log.txt
call flutter pub get >> log.txt 2>&1
echo Done flutter pub get >> log.txt
echo Running flutter run... >> log.txt
call flutter run >> log.txt 2>&1
echo Done flutter run >> log.txt
type log.txt
pause
