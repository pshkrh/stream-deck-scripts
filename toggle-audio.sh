#!/bin/bash
# Stream Deck Audio Output Toggler
# Switches between MacBook Air Speakers and PG27UCDM monitor
# Requires: switchaudio-osx (install via: brew install switchaudio-osx)

current=$(/opt/homebrew/bin/SwitchAudioSource -c)

if [[ "$current" == "MacBook Air Speakers" ]]; then
   /opt/homebrew/bin/SwitchAudioSource -s "PG27UCDM"
else
    /opt/homebrew/bin/SwitchAudioSource -s "MacBook Air Speakers"
fi
