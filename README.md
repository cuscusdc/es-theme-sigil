<p align="center"><img src="docs/banner.png" alt="SIGIL — Cybertribal for ROCKNIX" width="100%"></p>

<p align="center"><em>Organic thorns, gothic symmetry and a handheld interface that looks like a tattoo.</em></p>

<p align="center"><a href="#collections">Collections</a> · <a href="#configuration">Configuration</a> · <a href="#installation">Installation</a> · <a href="#português">Português</a></p>

---

## Collections

<p align="center"><img src="docs/collections.png" alt="Six original cybertribal collections: Crest, Cathedral, Thorn, Eclipse, Seraph and Blade" width="100%"></p>

SIGIL is an independently styled cybertribal adaptation of [es-theme-xmb-fcamod](https://github.com/jovemlcxx/es-theme-xmb-fcamod), designed for the **RG Cube XX / ROCKNIX 720×720**. The decorative artwork is original, vector-based and selectable without replacing your wallpapers.

### Ornament previews

These are rendered artwork previews, **not screenshots from a console**.

| Crest | Cathedral | Thorn |
|:---:|:---:|:---:|
| <img src="docs/preview-crest.png" width="250"> | <img src="docs/preview-cathedral.png" width="250"> | <img src="docs/preview-thorn.png" width="250"> |
| **Eclipse** | **Seraph** | **Blade** |
| <img src="docs/preview-eclipse.png" width="250"> | <img src="docs/preview-seraph.png" width="250"> | <img src="docs/preview-blade.png" width="250"> |

## Soft monochrome icons

SIGIL 5.2 restores the original base-theme drawings instead of replacing them with new illustrations. Two neutral finishes are generated locally from the user's own assets:

- **Soft Mono** — softened rounded PSP-style silhouettes, neutral grayscale and understated shadows.
- **Matte Mono** — clean pearl-gray flat silhouettes with no extra shine.
- **Original** — unmodified original icons.

The installer preserves the toolbox and does not redistribute the base icon binaries. ImageMagick 7 is required on the PC during installation.

## Configuration

Settings are provided as native EmulationStation theme subsets.

| Control | Choices |
|---|---|
| Tribal collection | Crest, Cathedral, Thorn, Eclipse, Seraph, Blade |
| Resolution | HD 1440×1440 or native 720×720 |
| Intensity | Intense, balanced, subtle, off |
| Palette | Silver, Blood, Violet, Ice, Gold, Emerald, Rose, Amber, Electric, Acid, Pearl, Crimson, Mint |
| Menu frame | Ornate, balanced, minimal, or any of the six collection frames |
| Console icons | Soft Mono, Matte Mono, Original |
| System layout | Centered, classic XMB, vertical |
| Menu text size | Compact, normal, large |
| Wallpaper brightness | Original, balanced, dark |
| Clock, game details, button icons | Independent settings |

**Performance:** native resolution reduces decoded texture memory on the H700. The UI itself remains 720×720. Menus use nine-slice borders so their artwork is not stretched with the panel.

## Installation

This repository distributes **the SIGIL overlay**, not the original third-party font, wallpapers, video, audio, or console/media icon binaries. You need a local copy of the compatible **es-theme-xmb-fcamod** base.

On a Linux PC with ImageMagick 7 installed:

```sh
git clone https://github.com/cuscusdc/es-theme-sigil.git
cd es-theme-sigil
./install.sh /path/to/es-theme-xmb-fcamod /path/to/es-theme-sigil
```

1. Copy the resulting folder into `/storage/roms/themes/` on ROCKNIX (SFTP or the file manager).
2. Open UI Settings and select `es-theme-sigil`.
3. Open Theme Configuration to choose the collection, palette, resolution and menu appearance.

The installer refuses to overwrite an existing output folder. Keep the upstream theme and your wallpapers as a backup.

### Compatibility

Target: RG Cube XX, 1:1 display, ROCKNIX's EmulationStation/FCAMOD theme format 7. Other devices and future builds are not guaranteed. XML and generated assets are validated statically; physical display testing is still pending.

## Português

O SIGIL é uma adaptação cybertribal do tema XMB FCAMOD, com seis coleções de desenhos próprios, 13 paletas, nove estilos de menu e resolução de ornamentos em 720 ou 1440 px. A instalação mantém os wallpapers, fontes e ícones do tema-base que você já possui. Use o modo nativo para consumir menos memória.

## Créditos e licença

- Base: [jovemlcxx/es-theme-xmb-fcamod](https://github.com/jovemlcxx/es-theme-xmb-fcamod).
- Original upstream inspiration and third-party credits are retained in [LICENSE](LICENSE).
- SIGIL's modifications and original decorative artwork are distributed under **CC BY-NC-SA 4.0**. Attribution, non-commercial use and share-alike are required.
- The installer does not assert or grant redistribution rights over the base theme's third-party assets. Do not sell the theme or bundle it commercially.

<p align="center"><em>Designed for a small screen. Drawn to leave a mark.</em></p>
