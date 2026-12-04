#!/bin/bash

> download.log

[ ! -d pic_dir ] && mkdir pic_dir
REFERER="https://movie.douban.com/subject/35400447/"

SEC_CH_UA_PLATFORM='"Windows"'
USER_AGENT='Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36'
SEC_CH_UA='"Not;A=Brand";v="99", "Google Chrome";v="139", "Chromium";v="139"'
DNT='1'
SEC_CH_UA_MOBILE='?0'

#cat urls.txt | xargs -P 50 -n 1 wget --timeout=10 --tries=1 -Nq -P ./pic_dir --show-progress
#cat urls.txt | xargs -P 50 -n 1 wget --timeout=10 --tries=1 -N -P ./pic_dir -nv -a download.log

export SEC_CH_UA_PLATFORM REFERER USER_AGENT SEC_CH_UA DNT SEC_CH_UA_MOBILE
cat urls.txt | xargs -P 50 -n 1 sh -c 'echo "Downloading: $1" >> download.log && wget \
  --header="sec-ch-ua-platform: $SEC_CH_UA_PLATFORM" \
  --header="Referer: $REFERER" \
  --header="User-Agent: $USER_AGENT" \
  --header="sec-ch-ua: $SEC_CH_UA" \
  --header="DNT: $DNT" \
  --header="sec-ch-ua-mobile: $SEC_CH_UA_MOBILE" \
--timeout=5 --tries=1 --retry-on-http-error=500,502,503,504 -Nq -P ./pic_dir "$1" >> download.log 2>> download.log || echo "FAILED: $1" >> download.log' sh
