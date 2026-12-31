#!/bin/bash

BotToken="7577642237:AAFSWhiUCL3V8M5rtlzWLguoV0Nj0Agpsek"
ChatID="1018092415"
LogDirection="/Users/ugur/speedTestBot/result.csv
SPEEDTEST_CMD="/opt/homebrew/bin/speedtest-cli" 
GunOrtalaması="/User/ugur/speedTestBot/daily.csv"
Date=$(date +%d-%m-%Y)
Time=$(date +%H:%M)
SONUC=$($SPEEDTEST_CMD --simple)
PING=$(echo "$SONUC" | grep 'Ping' | awk '{print $2}')
DOWNLOAD=$(echo "$SONUC" | grep 'Download' | awk '{print $2}')
UPLOAD=$(echo "$SONUC" | grep 'Upload' | awk '{print $2}')
PING=$(echo "$SONUC" | grep 'Ping' | awk '{print $2}')

