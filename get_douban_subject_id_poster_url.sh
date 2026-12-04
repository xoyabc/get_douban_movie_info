#!/bin/bash

> douban_subjects

cat movie.list |while read db_id
do
    echo -n "${db_id} " >> douban_subjects
    curl -s "https://movie.douban.com/subject/${db_id}/" \
  -H 'accept: text/html,application/xhtml+xml,application/xml;q=0.9,image/avif,image/webp,image/apng,*/*;q=0.8,application/signed-exchange;v=b3;q=0.7' \
  -H 'accept-language: zh-CN,zh;q=0.9,en;q=0.8' \
  -H 'cache-control: max-age=0' \
  -b 'bid=o1aANKXnO_4; dbcl2="57525233:d+u1vYzlL1A"; ck=fhVf; push_doumail_num=0; __utmc=30149280; __utmv=30149280.5752; __utmc=223695111; frodotk_db="48826937fdb8769ed9873ba7f92963da"; _pk_id.100001.4cf6=eff3de70a3c04ecd.1796209111.; _vwo_uuid_v2=D3DF970E73B5CF69B92513BE6C7451454|6e25c6811b4b05c04815aa0e45f53116; ap_v=0,6.0; _pk_ref.100001.4cf6=%5B%22%22%2C%22%22%2C1796367178%2C%22https%3A%2F%2Fsearch.douban.com%2Fmovie%2Fsubject_search%3Fsearch_text%3D%E6%94%BF%E5%8F%98%E7%9A%84%E9%85%8D%E4%B9%90%26cat%3D1002%22%5D; _pk_ses.100001.4cf6=1; __utma=30149280.1594157118.1795164464.1796348113.1796367178.16; __utmb=30149280.0.10.1796367178; __utmz=30149280.1796367178.16.13.utmcsr=search.douban.com|utmccn=(referral)|utmcmd=referral|utmcct=/movie/subject_search; __utma=223695111.138842663.1796209110.1796348113.1796367178.8; __utmb=223695111.0.10.1796367178; __utmz=223695111.1796367178.8.6.utmcsr=search.douban.com|utmccn=(referral)|utmcmd=referral|utmcct=/movie/subject_search; push_noty_num=0' \
  -H 'dnt: 1' \
  -H 'priority: u=0, i' \
  -H 'referer: https://search.douban.com/movie/subject_search?search_text=%E6%94%BF%E5%8F%98%E7%9A%84%E9%85%8D%E4%B9%90&cat=1002' \
  -H 'user-agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/139.0.0.0 Safari/537.36' |pup 'div[id="mainpic"] a img attr{src}' >> douban_subjects
    sleep 2
done

cat douban_subjects > urls.txt
