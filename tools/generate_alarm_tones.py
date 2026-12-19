import math
import struct
import wave
from pathlib import Path


OUTPUT_DIR = Path(__file__).resolve().parents[1] / "assets" / "audio"
SAMPLE_RATE = 44100
DURATION_SECONDS = 12


def write_tone(name, pattern, gain=0.72):
    frames = bytearray()
    for index in range(SAMPLE_RATE * DURATION_SECONDS):
        time = index / SAMPLE_RATE
        cycle = time % 1.0
        frequency = next(
            (frequency for start, frequency in pattern if start <= cycle),
            pattern[-1][1],
        )
        envelope = 1.0
        if pattern[0][0] == 0.0:
            segment_start = 0.0
            for start, _ in reversed(pattern):
                if start <= cycle:
                    segment_start = start
                    break
            segment_length = 0.25
            elapsed = cycle - segment_start
            envelope = min(1.0, elapsed / 0.015)
        sample = math.sin(2 * math.pi * frequency * time) * gain * envelope
        frames.extend(struct.pack("<h", int(max(-1.0, min(1.0, sample)) * 32767)))

    OUTPUT_DIR.mkdir(parents=True, exist_ok=True)
    with wave.open(str(OUTPUT_DIR / name), "wb") as output:
        output.setnchannels(1)
        output.setsampwidth(2)
        output.setframerate(SAMPLE_RATE)
        output.writeframes(frames)


write_tone("alarm_beep.wav", [(0.0, 880), (0.25, 0), (0.5, 880), (0.75, 0)])
write_tone("alarm_classic.wav", [(0.0, 660), (0.2, 880), (0.4, 660), (0.6, 880), (0.8, 0)])
write_tone("alarm_gentle.wav", [(0.0, 523), (0.35, 659), (0.7, 784)], gain=0.58)
