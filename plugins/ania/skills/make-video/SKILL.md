---
name: make-video
description: Use when the person wants a narrated video, explainer, tutorial, short or YouTube video made with Ania Studio — with their own avatar as presenter and their own cloned voice or a catalogue voice as narrator.
---

# Making a narrated video with Ania Studio

Flow (all tools on the `ania` MCP server):

1. `studio_listar_vozes` (each voice has a ~6 s sample and its live state) and `studio_listar_layouts`.
   To hear a voice say the person's own sentence: `studio_testar_voz` (free, up to 120 characters).
   Their own trained voice appears as `minha-<id>`.
2. `studio_criar_projeto` — presenter: their avatar from `my_avatars`, themselves on video, or none;
   16:9 or 9:16.
3. `studio_novo_episodio` (continue a series with `de`).
4. You write the script with the person, then `studio_escrever_roteiro`. If it returns problems, fix them and
   call it again. Stick to facts the person gave you; do not invent numbers or claims.
5. `studio_ver_episodio` — show the scenes.
6. `studio_renderizar` — it states the price (or that this render is free) and asks for confirmation like any
   spend. `legenda_no_video: false` makes a clean video without burned-in captions.
7. `studio_andamento` when the person asks → `studio_mostrar_video` (plays in the chat) /
   `studio_baixar` (1080p, 720p, .srt and .vtt).

Extras: own images or clips with `studio_enviar_midia`; another voice with `studio_trocar_voz` (`velocidade`
for pace); words pronounced wrong with `studio_pronuncia`. A failed voice stops the render without charging:
show the reason and let the person choose (later, another voice, or `trocar_voz_se_falhar: true`).
