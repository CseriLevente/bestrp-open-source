# qbx_seatbelt

Seat belts.

- Made by: Qbox, https://github.com/Qbox-project
- Original: https://github.com/Qbox-project/qbx_seatbelt/tree/05d4d47a23c92f594efba0d43b2b87777fbf7d73
- Licence: GNU General Public License v3.0 (`LICENSE` in this folder)
- Changed by BestRP, last on 2026-12-25

## What we changed

### `client/main.lua`

Changed on 2026-12-25, line 13. Original:

```
qbx.loadAudioBank('audiodirectory/seatbelt_sounds')
    qbx.playAudio({
        audioName = seatbelt and 'carbuckle' or 'carunbuckle',
        audioRef = 'seatbelt_soundset',
        source = cache.ped
    })
    ReleaseNamedScriptAudioBank('audiodirectory/seatbelt_sounds')
```

Ours:

```
--[[bestrp:sb1]] -- the click comes from bestrp_hud
```

### `fxmanifest.lua`

Changed on 2026-12-25, line 21. Original:

```
,
    'audiodirectory/seatbelt_sounds.awc',
    'data/seatbelt_sounds.dat54.rel'
}

data_file 'AUDIO_WAVEPACK' 'audiodirectory'
data_file 'AUDIO_SOUNDDATA' 'data/seatbelt_sounds.dat'
```

Ours:

```

} --[[bestrp:sb2]]
```

### Taken out

These files of the original are not on our server: `audiodirectory/seatbelt_sounds.awc`, `data/seatbelt_sounds.dat54.rel`.
