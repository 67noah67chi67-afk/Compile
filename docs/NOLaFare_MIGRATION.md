# Migração Psych Engine → NoLaFare Engine

Esta pasta é uma cópia de trabalho separada do projeto Godot original. A base é o Psych Engine oficial, arquivado em 31 de março de 2025, usado conforme a licença Apache 2.0. Os créditos do projeto original permanecem no código e no README.

## Objetivo

A NoLaFare será uma engine FNF para PC e Android que combina a compatibilidade de charts, mods, Lua/HScript e editores da Psych com os recursos já implementados na engine Godot do Noah: internacionalização, controles de gamepad, tela cheia, modos de janela, pasta de mods, otimização de spam, replay, HUD configurável, screenshots, skins, ferramentas JSON/Music Tools, treino, ghost replay e as músicas de menu/pausa.

## Primeira etapa concluída

O fork foi rebatizado para NoLaFare Engine, com pacote `com.nolafare.engine`, versão `0.5.0`, watermark opcional da Psych removido e carregamento padrão de mods habilitado para desktop e Android. O footer do menu também usa o nome NoLaFare.

## Próximas etapas de paridade

1. **PC e Android:** validar os comandos Lime/Haxe para Windows, Linux, macOS e Android; manter o carregamento de mods no Android e auditar dependências nativas.
2. **Idiomas:** migrar as 13 tabelas JSON da NoLaFare para o formato de frases da Psych, mantendo fallback e idioma automático.
3. **Música:** integrar as duas faixas CC0 de menu e `Let's Push Onward` na pausa, sem substituir a música das fases.
4. **Ferramentas:** reunir o Chart Editor da Psych com JSON Tools, Music Tools, otimização de spam, criador de dificuldades e importadores da NoLaFare.
5. **Gameplay:** portar modos fantasma, ondas, aleatório, invisível, espelho, oponente, morte súbita, perfeição, dreno, sem sustains, treino e ghost replay.
6. **Apresentação:** trocar menus e telas de carregamento por uma identidade visual NoLaFare, preservando acessibilidade, gamepad e toque no Android.
7. **Qualidade:** criar builds de teste para as duas plataformas e verificar mods Psych, JS Engine, vanilla, V-Slice e osu!mania.

## Limites importantes

Psych Engine é HaxeFlixel e a NoLaFare original é Godot 4; portanto, recursos não serão copiados por simples troca de nomes. Cada sistema precisa ser adaptado ao ciclo de estados, APIs de áudio, arquivos de mod e renderização da Psych. Lua/HScript continuam desktop-only nesta primeira etapa porque suas bibliotecas nativas precisam de uma validação específica no Android.
