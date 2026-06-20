import wave
import math
import struct
import os

def generate_tone(filename, frequency=440, duration=0.2, volume=0.5):
    sample_rate = 44100
    n_samples = int(sample_rate * duration)
    
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)
        wav_file.setsampwidth(2)
        wav_file.setframerate(sample_rate)
        
        for i in range(n_samples):
            t = i / sample_rate
            # Simple sine wave
            value = int(volume * 32767.0 * math.sin(2.0 * math.pi * frequency * t))
            # Apply envelope to avoid clicking
            if i < 1000: value = int(value * (i / 1000))
            if i > n_samples - 1000: value = int(value * ((n_samples - i) / 1000))
            
            data = struct.pack('<h', value)
            wav_file.writeframesraw(data)

os.makedirs('assets/audio', exist_ok=True)

# Dice Roll: Rapid sequence of random tones? Or just a short trill.
# Let's do a simple "blip" for move and a "rattle" for dice.

# Move Sound: High pitch blip
generate_tone('assets/audio/move.wav', frequency=880, duration=0.1)

# Dice Roll: Lower pitch, slightly longer
generate_tone('assets/audio/dice_roll.wav', frequency=400, duration=0.3)

# Win Sound: Major chord arpeggio
# We can't easily do chords with this simple script, just do a long high note
generate_tone('assets/audio/win.wav', frequency=523.25, duration=1.0) # C5

print("Audio files generated.")
