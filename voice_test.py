import asyncio
from pathlib import Path
import edge_tts

OUT = Path('output')
OUT.mkdir(exist_ok=True)
SAMPLES = {
    'tr': ('tr-TR-AhmetNeural', 'Roma, bir zamanlar dünyanın en güçlü imparatorluklarından biriydi. Peki nasıl çöktü? Cevap tek bir savaş değildi. Gotlar, Roma ile bazen savaşan, bazen de ittifak kuran Germen dili konuşan topluluklardı.'),
    'en': ('en-US-GuyNeural', 'Rome was once one of the most powerful empires in history. So how did it fall? The answer was not a single battle. The Goths were Germanic-speaking groups who sometimes fought Rome and sometimes allied with it.'),
}
async def main():
    for language, (voice, text) in SAMPLES.items():
        print(f'Generating {language} with {voice}')
        await edge_tts.Communicate(text, voice, rate='-8%').save(str(OUT / f'rome_voice_{language}.mp3'))
    print('Generated both sample audio files.')

if __name__ == '__main__':
    asyncio.run(main())
