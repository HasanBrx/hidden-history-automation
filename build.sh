#!/usr/bin/env bash
set -euo pipefail
mkdir -p output temp
imgs=(rome map crisis frontier visigoths ravenna constantinople)
tr=('Roma dünyanın en güçlü imparatorluklarından biriydi. Peki Batı Roma nasıl çöktü?' 'Gotlar, Karadeniz ve Tuna çevresinde yaşayan Germen dili konuşan topluluklardı.' 'Batı Roma siyasi ve ekonomik krizlerle zayıflıyordu.' 'Gotlar Roma ile bazen savaştı, bazen ittifak kurdu. Hunların baskısıyla bazı gruplar Roma topraklarına sığındı.' 'Bu gruplardan gelişen Vizigotlar, Alarik önderliğinde dört yüz on yılında Roma şehrini yağmaladı.' 'Dört yüz yetmiş altıda Batı Roma imparatoru tahttan indirildi.' 'Doğu Roma ise Konstantinopolis merkezli olarak yaklaşık bin yıl daha varlığını sürdürdü.')
en=('Rome was once one of the most powerful empires in history. So how did the West fall?' 'The Goths were Germanic-speaking groups living near the Black Sea and Danube.' 'Political and economic crises weakened the Western Roman Empire.' 'The Goths sometimes fought Rome and sometimes allied with it. Pressure from the Huns drove some groups into Roman territory.' 'The Visigoths emerged from Gothic groups. Under Alaric, they sacked Rome in four hundred and ten.' 'In four hundred and seventy-six, the last Western emperor was deposed.' 'The Eastern Roman Empire survived around Constantinople for nearly another thousand years.')
for lang in tr en; do
  for i in "${!imgs[@]}"; do
    if [[ "$lang" == tr ]]; then text="${tr[i]}"; else text="${en[i]}"; fi
    espeak-ng -v "$lang" -s 160 -w "temp/${lang}_${i}.wav" "$text"
    ffmpeg -y -loglevel error -loop 1 -framerate 24 -i "assets/${imgs[i]}.png" -i "temp/${lang}_${i}.wav" -vf "scale=540:960:force_original_aspect_ratio=increase,crop=540:960,format=yuv420p" -c:v libx264 -preset veryfast -crf 26 -c:a aac -b:a 128k -shortest "temp/${lang}_${i}.mp4"
  done
  : > "temp/${lang}_files.txt"
  for i in "${!imgs[@]}"; do printf "file '%s'\n" "${lang}_${i}.mp4" >> "temp/${lang}_files.txt"; done
  ffmpeg -y -loglevel error -f concat -safe 0 -i "temp/${lang}_files.txt" -c copy "output/rome_${lang}.mp4"
done
