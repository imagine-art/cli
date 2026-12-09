# ImagineArt CLI models

Every model the ImagineArt CLI can render with, grouped by type. This list comes from `imagine tools --json` (CLI 0.10.0, 2026-12-08): the model ids and per-model limits the ImagineArt MCP server publishes in its `generate_image` and `generate_video` tools. The server adds models often, so for the live list run:

```bash
imagine tools generate_image --json
imagine tools generate_video --json
```

Pick a model with `--model <id>`, spelled exactly as below:

```bash
imagine image "a lighthouse in a storm, oil painting" --model flux-3 --ratio 3:2
imagine video "waves crashing at dusk" --model veo-3.1 --duration 8
```

If you leave `--model` out, the server picks the default. A ratio, resolution or duration a model doesn't support is not an error: the server falls back to that model's default and the render still runs.

## Contents

- [Image (41)](#image-41)
- [Video (51)](#video-51)
- [Audio](#audio)
- [Upscaling](#upscaling)

## Image (41)

Default: `nano-banana-pro`. Free accounts default to `imagine-art-2.0` and can use only the models marked **Free**. Where a model lists several resolutions or quality levels, the first one is its default.

| Model | Aspect ratios | Resolution | Quality | Notes |
|---|---|---|---|---|
| `flux-1.1-pro-ultra` | 21:9, 16:9, 4:3, 3:2, 1:1, 2:3, 3:4, 9:16, 9:21 | — | — | — |
| `flux-2-max` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `flux-3` | 1:1, 3:2, 2:3, 5:4, 4:5, 9:16, 16:9, 21:9, 2:1, 7:5, 4:3, 3:4, 5:7, 1:2 | 1k, 2k, 4k | — | — |
| `flux-3.1` | auto, 21:9, 2:1, 16:9, 3:2, 7:5, 4:3, 5:4, 1:1, 4:5, 3:4, 5:7, 2:3, 9:16, 1:2 | 1k, 2k, 4k | — | — |
| `flux-klein` | 1:1, 9:16, 16:9, 4:3, 3:4 | 1K, 2K, 4K | — | — |
| `flux-klein-base` | 1:1, 9:16, 16:9, 4:3, 3:4 | 1K, 2K, 4K | — | — |
| `flux-kontext` | 21:9, 16:9, 4:3, 3:2, 1:1, 2:3, 3:4, 9:16, 9:21 | — | — | Edits only: needs a reference image |
| `gpt-image-1.5` | 1:1, 2:3, 3:2 | — | medium, low, high | Transparent background |
| `gpt-image-2` | 1:1, 4:3, 3:4, 3:2, 16:9, 9:16, 21:9, 2:3 | 1K, 2K, 4K | low, medium, high | — |
| `gpt-image-2.5-flare` | 1:1, 4:3, 3:4, 3:2, 16:9, 9:16, 21:9, 2:3, 4:5 | 2K, 1K, 4K | auto, low, medium, high, xhigh, max | Transparent background; Inpainting mask |
| `gpt-image-2.5-sunburst` | 1:1, 4:3, 3:4, 3:2, 16:9, 9:16, 21:9, 2:3, 4:5 | 2K, 1K, 4K | auto, low, medium, high, xhigh, max | Transparent background; Inpainting mask |
| `gpt-image-2.6-flare` | 1:1, 4:3, 3:4, 3:2, 16:9, 9:16, 21:9, 2:3, 4:5 | 2K, 1K, 4K | auto, low, medium, high, xhigh, max | Transparent background; Inpainting mask |
| `gpt-image-2.6-sunburst` | 1:1, 4:3, 3:4, 3:2, 16:9, 9:16, 21:9, 2:3, 4:5 | 2K, 1K, 4K | auto, low, medium, high, xhigh, max | Transparent background; Inpainting mask |
| `grok-image-2` | 2:1, 20:9, 16:9, 4:3, 3:2, 1:1, 2:3, 3:4, 9:16, 9:20, 1:2, 21:9, 5:2 | 1k, 1.5k, 2k | — | — |
| `ideogram-v3` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `ideogram-v4` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | **Free** |
| `ideogram-v4.5` | 1:1, 3:4, 9:16, 4:3, 16:9 | — | high, low, medium | — |
| `ideogram-v4.6` | 1:1, 3:4, 9:16, 4:3, 16:9 | — | high, low, medium | Transparent background |
| `imagine-art-1.5` | 1:1, 9:16, 16:9, 4:3, 3:4, 1:3, 3:1, 2:3, 3:2 | — | — | **Free** |
| `imagine-art-1.5-pro` | 1:1, 9:16, 16:9, 4:3, 3:4, 1:3, 3:1, 2:3, 3:2 | — | — | **Free** |
| `imagine-art-2.0` | 1:1, 9:16, 16:9, 4:3, 3:4, 2:3, 3:2, 21:9, 4:5, 5:4 | — | — | **Free** |
| `kling-v4` | 16:9, 9:16, 1:1, 4:3, 3:4, 3:2, 2:3, 21:9 | 2K, 4K, 8K | — | — |
| `krea-3` | 1:1, 3:4, 4:3, 9:16, 16:9 | 1K, 2K | — | — |
| `midjourney-v7` | 1:1, 16:9, 9:16, 4:3, 3:4, 3:2, 2:3, 21:9, 9:21 | — | — | — |
| `minimax-image` | 1:1, 16:9, 9:16, 4:3, 3:4, 3:2, 2:3, 21:9 | — | — | — |
| `nano-banana` | 21:9, 16:9, 3:2, 4:3, 5:4, 1:1, 4:5, 3:4, 2:3, 9:16 | — | — | **Free** |
| `nano-banana-2` | 21:9, 16:9, 3:2, 4:3, 5:4, 1:1, 4:5, 3:4, 2:3, 9:16 | 1K, 2K, 4K | — | — |
| `nano-banana-2.1` | 1:1, 4:3, 3:4, 3:2, 2:3, 5:4, 4:5, 1:8, 8:1, 1:4, 4:1, 9:16, 16:9 | 1K, 2K, 4K | — | — |
| `nano-banana-lite` | 21:9, 16:9, 3:2, 4:3, 5:4, 1:1, 4:5, 3:4, 2:3, 9:16, 4:1, 1:4, 8:1, 1:8 | — | — | **Free** |
| `nano-banana-pro` | 21:9, 16:9, 3:2, 4:3, 5:4, 1:1, 4:5, 3:4, 2:3, 9:16 | 1K, 2K, 4K | — | — |
| `qwen-image-2.1` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | **Free** |
| `qwen-image-3` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `recraft-v4` | 1:1, 4:3, 3:4, 9:16, 16:9 | — | — | — |
| `recraft-v4-pro` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `recraft-v4.1` | 1:1, 4:3, 3:4, 16:9, 9:16 | — | — | **Free** |
| `seedream-v4.5` | 1:1, 2:3, 3:2, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `seedream-v5-lite` | 1:1, 2:3, 3:2, 4:3, 3:4, 16:9, 9:16 | 2K, 4K | — | — |
| `seedream-v5-pro` | 1:1, 2:3, 3:2, 4:3, 3:4, 16:9, 9:16 | — | — | — |
| `seedream-v5.5` | 1:1, 2:3, 3:2, 4:3, 3:4, 16:9, 9:16 | 2K, 1K | — | — |
| `xAI-grok-imagine` | 2:1, 20:9, 19.5:9, 16:9, 4:3, 3:2, 1:1, 2:3, 3:4, 9:16, 9:19.5, 9:20, 1:2 | — | — | **Free** |
| `z-image-turbo` | 1:1, 4:3, 3:4, 1:3, 3:1, 2:3, 3:2, 9:16, 16:9 | — | — | — |

Any image model can take a reference image (`--image`) for an edit or variation; models without image-to-image fall back to text-to-image.

## Video (51)

Default: `ltx-2.3`. Durations are in seconds. Where a model lists several resolutions, the first one is its default. One `--image` animates that still. More than one image, or a video or audio reference, makes a reference-to-video render on the models whose **References** column lists them.

| Model | Aspect ratios | Durations (s) | Resolution | References | Notes |
|---|---|---|---|---|---|
| `flux-3-max` | 21:9, 16:9, 4:3, 1:1, 3:4, 9:16, 9:21 | 5 through 20 (any whole second) | 720p | — | — |
| `flux-3-video` | 21:9, 16:9, 4:3, 1:1, 3:4, 9:16, 9:21 | 5 through 20 (any whole second) | 720p, 1080p | — | — |
| `frame-1.0` | 16:9, 9:16, 4:5, 5:4, 1:1 | none (the video lasts as long as the audio) | 720p, 360p | — | Talking avatar: one image plus one audio track; length follows the audio |
| `google-omni-flash` | 16:9, 9:16 | 3, 4, 5, 6, 7, 8, 9, 10 | none (resolution is ignored) | image (at least one required) | Can edit a source video |
| `google-omni-flash-1.2` | 16:9, 9:16 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 720p, 1080p, 4k | image (at least one required) | Can edit a source video |
| `grok-imagine-1.5` | 16:9, 9:16, 4:3, 3:4, 3:2, 2:3, 1:1 | 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 | 480p, 720p | image (optional) | — |
| `grok-imagine-video` | 16:9, 9:16, 4:3, 3:4, 3:2, 2:3, 1:1 | 1, 2, 3, 4, 5, 6, 7, 8, 9, 10 | 480p, 720p | image (optional) | — |
| `hailuo-02` | none (always uses 16:9) | 6, 10 | 768p, 512p | — | — |
| `hailuo-02-pro` | none (always uses 16:9) | 6 | none (resolution is ignored) | — | — |
| `hailuo-2-3-pro` | 16:9 | 6 | 1080p | — | — |
| `hailuo-2-3-sd` | 16:9 | 6, 10 | 768p | — | — |
| `happy-wan` | 16:9, 9:16, 1:1, 4:3, 3:4 | 4 through 45 (any whole second) | 480p, 720p, 1080p | image, video, audio (all optional) | — |
| `happy_horse` | 16:9, 9:16, 1:1, 4:3, 3:4 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 720p, 1080p | image (at least one required) | — |
| `kling-2.5-turbo-pro` | 16:9, 9:16, 1:1 | 5, 10 | none (resolution is ignored) | — | — |
| `kling-2.6-pro` | 16:9, 9:16, 1:1 | 5, 10 | none (resolution is ignored) | — | — |
| `kling-3.0-4k` | 16:9, 9:16, 1:1 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 4k | — | — |
| `kling-3.0-pro` | 16:9, 9:16, 1:1 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 1080p | — | — |
| `kling-3.0-turbo-pro` | 16:9, 9:16, 1:1 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | none (resolution is ignored) | — | — |
| `kling-3.0-turbo-sd` | 16:9, 9:16, 1:1 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | none (resolution is ignored) | — | — |
| `kling-4-flash` | 16:9, 9:16, 21:9, 1:1 | 3 through 20 (any whole second) | 720p | — | — |
| `kling-4.0` | 16:9, 9:16, 1:1, 21:9 | 3 through 30 (any whole second) | 720p, 1080p | image, video (all optional) | — |
| `kling-o1` | 16:9, 9:16, 1:1 | 5, 10 | none (resolution is ignored) | image (optional) | Edits only: needs a source video |
| `kling-o1-edit` | none (an edit keeps the source video's framing) | 5, 10 | none (resolution is ignored) | — | Edits only: needs a source video |
| `kling-o3` | 16:9, 9:16, 1:1 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | none (resolution is ignored) | — | Edits only: needs a source video |
| `kling-o3-edit` | none (an edit keeps the source video's framing) | none (an edit keeps the source video's length) | none (resolution is ignored) | — | Edits only: needs a source video |
| `ltx-2.3` | 16:9, 9:16 | 6, 8, 10 | 1080p, 1440p, 2160p | — | — |
| `luma-ray2` | 21:9, 16:9, 9:16, 4:3, 3:4, 9:21 | 5, 9 | 540p, 720p, 1080p | — | — |
| `magi-2` | 16:9, 9:16, 3:4, 4:3, 21:9, 1:1 | 4 through 30 (any whole second) | 1080p | image, video, audio (all optional) | — |
| `minimax-h3` | 21:9, 16:9, 4:3, 1:1, 3:4, 9:16 | 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 480P, 768P, 2K, 4K | image, video, audio (all optional) | — |
| `minimax-h3-max` | 21:9, 16:9, 4:3, 1:1, 3:4, 9:16 | 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 480P, 768P | image, video, audio (all optional) | — |
| `pika-2.2` | 16:9, 9:16, 2:3, 3:2, 1:1, 5:4, 4:5 | 5, 10 | 720p, 1080p | — | — |
| `pixverse-v6` | 16:9, 9:16, 4:3, 3:4, 1:1, 2:3, 3:2, 21:9 | 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 360p, 540p, 720p, 1080p | — | — |
| `runway-4.5` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9 | 5, 8, 10 | 720p | — | — |
| `runway-gen4-turbo` | 16:9, 9:16, 1:1, 3:1 | 5, 10 | none (resolution is ignored) | — | Animates exactly one image |
| `seedance-1.5-pro` | 21:9, 16:9, 9:16, 3:4, 4:3, 1:1 | 4, 5, 6, 7, 8, 9, 10, 11, 12 | 480p, 720p | — | — |
| `seedance-2.0` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9, adaptive | 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 480p, 720p, 1080p | image, video, audio (all optional) | — |
| `seedance-2.0-fast` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9, adaptive | 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 480p, 720p | image, video, audio (all optional) | — |
| `seedance-2.0-mini` | 21:9, 16:9, 4:3, 1:1, 3:4, 9:16 | 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15 | 480p, 720p | image, video, audio (all optional) | — |
| `seedance-2.5` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9, adaptive | 4 through 30 (any whole second) | 480p, 720p, 1080p | image, video, audio (all optional) | — |
| `seedance-2.5-draft` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9, adaptive | 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 20, 25, 30 | 480p | image, video, audio (all optional) | Cheap 480p draft, then finish the same video in 1080p |
| `seedance-2.5-flash` | 16:9, 4:3, 1:1, 3:4, 9:16, 21:9 | 4 through 30 (any whole second) | 480p, 720p | image, video, audio (all optional) | — |
| `seedance-pro-fast` | 16:9, 4:3, 1:1, 9:16, 21:9, 3:4 | 3, 4, 5, 6, 7, 8, 9, 10, 11, 12 | 480p, 720p, 1080p | — | — |
| `sora-2` | 16:9, 9:16 | 4, 8, 12 | 720p | — | — |
| `sora-2-pro` | 16:9, 9:16 | 4, 8, 12 | 720p, 1080p | — | — |
| `veo-3.1` | 16:9, 9:16 | 4, 6, 8 | 720p, 1080p, 4k | image (optional) | — |
| `veo-3.1-fast` | 16:9, 9:16 | 4, 6, 8 | 720p, 1080p, 4k | — | — |
| `veo-3.1-lite` | 16:9, 9:16 | 4, 6, 8 | 720p, 1080p | — | — |
| `wan-2.2` | none (always uses 16:9) | none (always uses 6) | none (resolution is ignored) | — | — |
| `wan-2.5` | 16:9, 9:16, 1:1 | 5, 10 | 720p, 480p, 1080p | — | — |
| `wan-2.6` | 16:9, 9:16, 1:1, 4:3, 3:4 | 5, 10, 15 | 720p, 1080p | video (at least one required) | — |
| `wan-3` | 16:9, 4:3, 1:1, 3:4, 9:16, adaptive | 2 through 30 (any whole second) | 480p, 720p, 1080p | image, video, audio (all optional) | — |

## Audio

| Type | Model | CLI | Limits |
|---|---|---|---|
| Music | Server default (not selectable) | `imagine music` | 1 to 90 s (default 10); `--variation music` or `instrumental` |
| Speech (voiceover) | ElevenLabs v3 | `imagine call generate_speech` | Up to 5000 characters; stock and cloned voices; emotion tags such as `[whispers]` |
| Sound effects | ElevenLabs | `imagine call generate_sound_effect` | Foley, ambience, impacts, loops |

## Upscaling

| Type | Model | CLI | Limits |
|---|---|---|---|
| Video upscale | `topaz` | `imagine call upscale_video` | Upscale factor 1 to 4, decimals allowed; frame rate 16 to 60; needs a paid plan |
