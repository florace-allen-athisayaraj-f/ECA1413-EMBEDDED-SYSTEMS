@echo off
REM Scripted firmware flashing of the ESP32 using esptool (Experiment 12)
REM Change COM3 and the build paths to match your system.

REM 1. Install and verify esptool
python -m pip install esptool
python -m esptool version

REM 2. Detect the ESP32
python -m esptool --port COM3 chip-id

REM 3. Flash the exported firmware (addresses: bootloader 0x1000, partitions 0x8000, boot_app0 0xE000, app 0x10000)
python -m esptool --port COM3 --baud 921600 write-flash --flash-mode dio --flash-freq 80m --flash-size 4MB 0x1000 "C:\Users\USER\Documents\Arduino\ESP32_PySerial_Test\build\esp32.esp32.esp32\ESP32_PySerial_Test.ino.bootloader.bin" 0x8000 "C:\Users\USER\Documents\Arduino\ESP32_PySerial_Test\build\esp32.esp32.esp32\ESP32_PySerial_Test.ino.partitions.bin" 0xe000 "C:\Users\USER\Documents\Arduino\ESP32_PySerial_Test\build\esp32.esp32.esp32\boot_app0.bin" 0x10000 "C:\Users\USER\Documents\Arduino\ESP32_PySerial_Test\build\esp32.esp32.esp32\ESP32_PySerial_Test.ino.bin"

REM 4. Run the PySerial test
python test_esp32.py
