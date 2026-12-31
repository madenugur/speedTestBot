#!/bin/bash

BotToken="your_bot_token" #change it, has to be your bot token
ChatID="your_chat_id" #change it,has to be your chat id
LogDirection="/Users/ugur/speedTestBot/result.csv"
SPEEDTEST_CMD="/usr/local/bin/speedtest-cli"
DAILYRESULT="/Users/ugur/speedTestBot/daily.csv"

Date=$(date +%d-%m-%Y)
Date2=$(date +%Y-%m-%d)  
Time=$(date +%H:%M)
Time_INT=$(date +%H%M)

SONUC=$($SPEEDTEST_CMD --simple)
PING=$(echo "$SONUC" | grep 'Ping' | awk '{print $2}')
DOWNLOAD=$(echo "$SONUC" | grep 'Download' | awk '{print $2}')
UPLOAD=$(echo "$SONUC" | grep 'Upload' | awk '{print $2}')

echo "$Date,$Time,$PING,$DOWNLOAD,$UPLOAD" >> "$LogDirection"

curl -s -X POST \
  "https://api.telegram.org/bot$BotToken/sendMessage" \
  -d "chat_id=$ChatID" \
  -d "text=Speedtest Sonucu:
Zaman: $Time
Ping: $PING ms
Download: $DOWNLOAD Mb/s
Upload: $UPLOAD Mb/s"



if (( 10#$Time_INT >= 2330 )); then

    TODAY_DATA=$(grep "$Date" "$LogDirection")

    read AVG_PING AVG_DL AVG_UL <<< $(echo "$TODAY_DATA" | awk -F',' '
    {
        ping += $3
        dl += $4
        ul += $5
        n++
    }
    END {
        printf "%.2f %.2f %.2f" , ping/n, dl/n, ul/n
    }
    ')

    echo "$Date,$AVG_PING,$AVG_DL,$AVG_UL" >> "$DAILYRESULT"

fi

