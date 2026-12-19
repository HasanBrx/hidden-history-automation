#!/usr/bin/env bash
set -euo pipefail
mkdir -p output tmp
for lang in tr en; do
  if [ "$lang" = tr ]; then
    text='Gotlar, Roma ile bazen savaşan, bazen de ittifak kuran topluluklardı. Vizigotlar, Got topluluklarından zamanla gelişti. Alarik liderliğindeki kuvvetler dört yüz on yılında Roma şehrini yağmaladı.'
    title='HIDDEN HISTORY - TURKCE TEST'
  else
    text='The Goths were groups who sometimes fought Rome and sometimes allied with it. The Visigoths emerged over time from Gothic groups. Forces led by Alaric sacked the city of Rome in four hundred and ten.'
    title='HIDDEN HISTORY - ENGLISH TEST'
  fi
  espeak-ng -v "$lang" -s 145 -w "tmp/$lang.wav" "$text"
  duration=$(ffprobe -v error -show_entries format=duration -of default=noprint_wrappers=1:nokey=1 "tmp/$lang.wav")
  ffmpeg -y -loglevel error -f lavfi -i 'color=c=0x14263a:s=540x960:r=24' -i "tmp/$lang.wav" -t "$duration" -c:v libx264 -pix_fmt yuv420p -c:a aac -shortest "output/hidden_history_${lang}_test.mp4"
done
