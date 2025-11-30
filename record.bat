:_start
set "USERNAME=username"
set "PASSWORD=password"
set "ADDRESS=192.168.0.1"
set "PORT=554"
set "QUALITY=2"

set "FILE_PATH=%USERPROFILE%/Videos"
set "FILE_NAME=ffmpeg-record_%%Y-%%m-%%d_%%Hh-%%Mm-%%Ss"
set "FILE_EXT=mkv"

set "VIDEO_DURATION=43200"
cls

ffmpeg\bin\ffmpeg.exe ^
  -i "rtsp://%USERNAME%:%PASSWORD%@%ADDRESS%:%PORT%/stream%QUALITY%" ^
  -c copy ^
  -f segment ^
  -segment_time %VIDEO_DURATION% ^
  -strftime 1 ^
  "%FILE_PATH%\%FILE_NAME%.%FILE_EXT%"
goto _start