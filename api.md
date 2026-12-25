# Referência da API

Lua 5.4. Gerado de `api.json` por `tools/build.py`.

- [Callbacks](#callbacks)
- [Eventos do jogo](#eventos-do-jogo)
- [Opções no menu](#opções-no-menu)
- [Desenho](#desenho)
- [Desenho no mundo](#desenho-no-mundo)
- [Imagens](#imagens)
- [Jogadores](#jogadores)
- [Visual de um jogador](#visual-de-um-jogador)
- [Elementos no ESP](#elementos-no-esp)
- [Armas no chão e granadas](#armas-no-chão-e-granadas)
- [Comando](#comando)
- [Trace](#trace)
- [Opções do sunshine](#opções-do-sunshine)
- [Jogo](#jogo)
- [Teclado e mouse](#teclado-e-mouse)
- [Cliente e dados](#cliente-e-dados)
- [Vetor, cor e matemática](#vetor-cor-e-matemática)

## Callbacks

Funções que o menu chama para você. Um erro dentro de um callback descarrega o script e aparece em vermelho na lista e no console.

| Chamada | Devolve | |
| --- | --- | --- |
| `callbacks.add(name, fn)` |  | registra uma função; pode haver várias para o mesmo nome |
| `callbacks.remove(name, fn)` |  | tira a função registrada |
| `"paint"` | fn() | todo quadro; é aqui que se usa render.* |
| `"menu_paint"` | fn() | todo quadro com o menu aberto, por cima dele |
| `"create_move"` | fn(cmd) | antes de cada comando ir para o servidor |
| `"override_view"` | fn(view) | câmera: leia e troque view.fov, view.origin e view.angles |
| `"shot"` | fn(s) | o resultado de um tiro seu: s.hit, s.target, s.reason, s.hitgroup, s.damage, s.expected_damage, s.health (acerto), s.hitchance (erro) e s.aimed (false em granada e tiro manual) |
| `"frame_stage"` | fn(stage) | etapas do quadro do jogo |
| `"level_init"` | fn(map) | entrou num mapa |
| `"level_shutdown"` | fn() | saiu do mapa |
| `"unload"` | fn() | o script vai ser descarregado |

## Eventos do jogo

Também entram por callbacks.add, com o nome do evento. Nomes aceitos: player_death, player_hurt, player_spawn, player_footstep, bullet_impact, weapon_fire, round_start, round_end, round_freeze_end, bomb_planted, bomb_defused, bomb_exploded, begin_new_match, item_purchase, vote_cast.

| Chamada | Devolve | |
| --- | --- | --- |
| `e:get_int(key)` | número | por exemplo "dmg_health", "health", "hitgroup" |
| `e:get_float(key)` | número |  |
| `e:get_bool(key)` | bool | por exemplo "headshot" |
| `e:get_player(key)` | player \| nil | por exemplo "attacker", "userid" |

## Opções no menu

Crie no começo do script. Elas aparecem na página do script e o valor escolhido fica salvo.

| Chamada | Devolve | |
| --- | --- | --- |
| `ui.checkbox(name[, default])` | elemento |  |
| `ui.slider(name, min, max[, default[, format]])` | elemento | com inteiros vira um slider inteiro; format é como "%d%%" ou "%.1f s" |
| `ui.combo(name, items[, default])` | elemento | get() devolve o número e o texto; o primeiro item é 1 |
| `ui.color(name[, color])` | elemento |  |
| `ui.input(name[, text])` | elemento |  |
| `ui.button(name, fn)` | elemento |  |
| `ui.label(text[, color])` | elemento |  |
| `el:get()` | valor |  |
| `el:set(value)` |  |  |
| `el:set_visible(bool)` |  | esconde ou mostra |
| `el:popup(fn)` | elemento | o que for criado dentro de fn fica na engrenagem ao lado |

## Desenho

Só dentro de "paint" e "menu_paint". Medidas em pixels da tela.

| Chamada | Devolve | |
| --- | --- | --- |
| `render.text(x, y, text, color[, flags[, font]])` |  | flags: c centro, C centro nos dois eixos, r direita, o contorno, s sombra, b negrito, + maior, - menor, p fonte pixel |
| `render.measure_text(text[, flags[, font]])` | w, h |  |
| `render.load_font(file, size)` | font \| nil, erro | .ttf ou .otf na pasta fonts; até 24 fontes |
| `render.line(x1, y1, x2, y2, color[, thick])` |  |  |
| `render.rect(x, y, w, h, color[, round[, thick]])` |  | só a borda |
| `render.rect_filled(x, y, w, h, color[, round])` |  |  |
| `render.gradient(x, y, w, h, left, right[, bottom_right, bottom_left[, round]])` |  |  |
| `render.circle(x, y, radius, color[, thick])` |  |  |
| `render.circle_filled(x, y, radius, color)` |  |  |
| `render.triangle(x1, y1, x2, y2, x3, y3, color)` |  |  |
| `render.polyline({x, y, ...}, color[, thick[, closed]])` |  |  |
| `render.glow(fn)` |  | o que fn desenhar vira brilho borrado; desenhe por cima depois |
| `render.shadow(x, y, w, h, color[, size[, round]])` |  | halo macio em volta de um retângulo |
| `render.arc(x, y, radius, from, to, color[, thick])` |  | em graus: 0 fica em cima e cresce no sentido do relógio |
| `render.blur(x, y, w, h[, round])` |  | desfoca o jogo atrás do retângulo |
| `render.push_clip(x, y, w, h)` |  | limita o desenho a uma área |
| `render.pop_clip()` |  |  |
| `render.screen_size()` | w, h |  |
| `render.world_to_screen(vec)` | x, y \| nil | nil quando o ponto está fora da tela |

## Desenho no mundo

Também só em "paint" e "menu_paint". As posições são vetores do mapa; o que passa atrás da câmera é cortado no lugar certo. Devolvem false quando não há nada na tela.

| Chamada | Devolve | |
| --- | --- | --- |
| `render.world_line(from, to, color[, thick])` | bool |  |
| `render.world_circle(center, radius, color[, thick[, fill]])` | bool | deitado no chão; fill é a cor de dentro, e thick 0 tira a borda |
| `render.world_box(mins, maxs, color[, thick])` | bool | as 12 arestas de uma caixa |
| `render.world_polygon({vector, ...}, color[, border[, thick]])` | bool | polígono convexo de 3 a 64 pontos |
| `render.camera()` | tabela \| nil | origin, angles e fov deste quadro |

## Imagens

png, jpg, bmp e gif na pasta images. Até 32 por script. O gif anda sozinho.

| Chamada | Devolve | |
| --- | --- | --- |
| `render.load_image(file)` | img \| nil, erro | pode ser no começo do script |
| `render.image(img, x, y[, w, h[, color[, round]]])` |  |  |
| `render.image_uv(img, x, y, w, h, u0, v0, u1, v1[, color])` |  | só um pedaço da imagem |
| `img:size()` | w, h |  |
| `img:frames()` | número |  |
| `img:frame()` | número |  |
| `img:set_frame(i)` |  |  |
| `img:set_speed(x)` |  | 1 é a velocidade normal |
| `img:reset()` |  |  |
| `render.avatar(player, x, y, size[, round[, color]])` | bool | foto da Steam; false enquanto não chega e para bots |
| `render.weapon_icon(name, x, y, height[, color])` | w, h \| nil | ícone do jogo, com o nome de player:get_weapon() |

## Jogadores

| Chamada | Devolve | |
| --- | --- | --- |
| `entity.get_local()` | player \| nil | você |
| `entity.get_players([enemies_only])` | lista |  |
| `player:get_name()` | texto |  |
| `player:get_health()` | número |  |
| `player:get_armor()` | número |  |
| `player:has_helmet()` | bool |  |
| `player:has_defuser()` | bool |  |
| `player:is_defusing()` | bool |  |
| `player:get_team()` | número | 2 é TR, 3 é CT |
| `player:get_money()` | número |  |
| `player:get_ping()` | número |  |
| `player:get_steamid()` | texto |  |
| `player:get_index()` | número |  |
| `player:is_alive()` | bool |  |
| `player:is_enemy()` | bool |  |
| `player:is_local()` | bool |  |
| `player:is_scoped()` | bool |  |
| `player:is_on_ground()` | bool |  |
| `player:get_weapon()` | texto | "ak47", "awp"... |
| `player:get_ammo()` | pente, máximo |  |
| `player:get_origin()` | vector |  |
| `player:get_eye_pos()` | vector |  |
| `player:get_velocity()` | vector |  |
| `player:get_bone_pos(name)` | vector \| nil | head, neck, chest, stomach, pelvis, left_hand, right_hand, left_foot, right_foot ou o número do osso |
| `player:get_bbox()` | x1, y1, x2, y2 \| nil | a caixa na tela |
| `player:get_prop(class, field[, type])` | valor \| nil | lê um campo do jogo; class é a classe que declara o campo; type: int, uint, byte, short, int64, bool, float, vector, string |

## Visual de um jogador

Vale para um jogador só e passa na frente do que está no menu, até o script sair, o mapa acabar ou você chamar com nil. O glow segue os mesmos limites do glow do menu.

| Chamada | Devolve | |
| --- | --- | --- |
| `player:set_chams({ visible = color, walls = color })` | bool | cor liga a camada, false desliga; a que ficar de fora continua como no menu. false quando o jogador está morto |
| `material = "flat", walls_material = "flat"` |  | na mesma tabela: liquid, metallic, matte, flat, bloom, outlines, glow, electric, distortion, hologram, pearl e wireframe. metallic, electric e pearl só existem à vista |
| `player:set_chams(nil)` | bool | volta ao que está no menu |
| `player:set_glow(color)` | bool |  |
| `player:set_glow(nil)` | bool |  |

## Elementos no ESP

Entram no ESP dos inimigos e aliados, em ordem com os outros elementos, quando o ESP deles está ligado. A função recebe o jogador cerca de 60 vezes por segundo; devolva nil para não mostrar nada. Até 16 por script.

| Chamada | Devolve | |
| --- | --- | --- |
| `esp.add_flag(name, fn)` |  | fn(player) devolve texto[, cor]; aparece junto das flags |
| `esp.add_text(name, position, fn)` |  | position: "top" ou "bottom"; fn(player) devolve texto[, cor] |
| `esp.add_bar(name, position, fn)` |  | position: "left", "top", "bottom" ou "right"; fn(player) devolve de 0 a 1[, cor[, texto]] |
| `esp.remove(name)` | bool | criar de novo com o mesmo nome troca o anterior |

## Armas no chão e granadas

| Chamada | Devolve | |
| --- | --- | --- |
| `entity.get_items()` | lista | armas e itens no chão |
| `entity.get_projectiles()` | lista | granadas no ar e fogo |
| `object:is_valid()` | bool |  |
| `object:get_name()` | texto \| nil | "ak47", "smoke", "flashbang", "he grenade", "molotov", "decoy", "fire" |
| `object:get_class()` | texto |  |
| `object:get_index()` | número |  |
| `object:get_origin()` | vector \| nil |  |
| `object:get_prop(class, field[, type])` | valor \| nil |  |

## Comando

O objeto que chega em "create_move". Botões: IN_ATTACK, IN_ATTACK2, IN_JUMP, IN_DUCK, IN_FORWARD, IN_BACK, IN_MOVELEFT, IN_MOVERIGHT, IN_USE, IN_RELOAD, IN_SPEED, IN_ZOOM, IN_INSPECT.

| Chamada | Devolve | |
| --- | --- | --- |
| `cmd:get_buttons()` | número | todos os botões juntos |
| `cmd:has_button(button)` | bool |  |
| `cmd:set_button(button, bool)` |  | aperta ou solta |
| `cmd:get_move()` | frente, lado | de -1 a 1; lado positivo é a esquerda |
| `cmd:set_move(forward, side)` |  |  |
| `cmd:get_viewangles()` | vector | só leitura: a mira final é decidida pelo menu |
| `cmd.command_number` | número |  |

## Trace

Só em create_move, override_view, frame_stage e eventos. Em paint dá erro: o desenho roda em outra thread.

| Chamada | Devolve | |
| --- | --- | --- |
| `trace.line(from, to[, skip])` | tabela | fraction, end_pos, normal, start_solid e player (quem foi atingido) |
| `trace.visible(from, to[, skip])` | bool | nada no caminho |

## Opções do sunshine

Lê e muda as opções do próprio menu: chams, névoa, bloom, viewmodel, câmera, tudo. Os nomes estão em options.md.

| Chamada | Devolve | |
| --- | --- | --- |
| `menu.list([text])` | lista | { category, name, type } de cada opção que tem esse texto |
| `menu.get(category, name)` | valor \| nil |  |
| `menu.set(category, name, value)` | bool | vale na hora; só entra na config se você salvar |
| `menu.type(category, name)` | texto \| nil | toggle, boolean, integer, number, color, vector, flags ou string |
| `menu.override(category, name, value)` | bool | troca a opção sem mexer no perfil: o valor do usuário volta quando o script solta, sai ou dá erro, e é ele que fica salvo |
| `menu.release([category, name])` | bool | solta uma opção, ou todas as deste script |
| `menu.find(category, name)` | opção \| nil | guarda a opção: o:get(), o:set(v), o:override(v) e o:release() |

## Jogo

| Chamada | Devolve | |
| --- | --- | --- |
| `engine.exec(command)` | bool, erro | comando do console; veja os limites |
| `engine.is_in_game()` | bool |  |
| `engine.get_map_name()` | texto | "de_mirage" |
| `cvar.get(name)` | valor \| nil |  |
| `cvar.set(name, value)` | bool, erro |  |
| `globals.curtime()` | segundos | tempo do servidor |
| `globals.tickcount()` | número |  |
| `globals.realtime()` | segundos |  |
| `globals.frametime()` | segundos |  |

## Teclado e mouse

Teclas: letra, dígito, código virtual do Windows ou nome (SPACE, SHIFT, CTRL, ALT, TAB, ENTER, ESC, UP, DOWN, LEFT, RIGHT, MOUSE1 a MOUSE5, F1 a F12, INSERT, DELETE, HOME, END, PAGEUP, PAGEDOWN, CAPSLOCK, BACKSPACE). Enquanto você digita no menu, elas contam como soltas.

| Chamada | Devolve | |
| --- | --- | --- |
| `input.is_key_down(key)` | bool | está apertada |
| `input.is_key_pressed(key)` | bool | foi apertada agora |
| `input.mouse_pos()` | x, y |  |
| `input.is_menu_open()` | bool |  |

## Cliente e dados

db guarda até 1 MB por script e continua lá depois de fechar o jogo.

| Chamada | Devolve | |
| --- | --- | --- |
| `client.notify(text[, color[, seconds]])` |  | aviso no canto da tela |
| `client.play_sound(name[, volume])` | bool | um .wav da pasta sounds, ou um som do jogo como "sounds/ui/coin_pickup_01"; volume de 0 a 100 |
| `effects.particle(path, position[, seconds])` | bool | partícula do jogo, como "particles/embedded/halo.vpcf"; até 24 ao mesmo tempo |
| `client.delay(seconds, fn)` |  | chama fn uma vez, depois |
| `client.time()` | segundos | desde que o menu abriu |
| `client.frametime()` | segundos |  |
| `client.fps()` | número |  |
| `client.username()` | texto |  |
| `db.get(key[, default])` | valor |  |
| `db.set(key, value)` |  | texto, número, bool ou tabela; nil apaga |
| `db.delete(key)` |  |  |
| `db.keys()` | lista |  |
| `json.encode(value[, pretty])` | texto |  |
| `json.decode(text)` | valor \| nil, erro |  |
| `print(...)` |  | vai para a aba console |
| `print_error(...)` |  |  |
| `script.name` | texto |  |
| `script.unload()` |  | o script descarrega a si mesmo |

## Vetor, cor e matemática

| Chamada | Devolve | |
| --- | --- | --- |
| `vector(x, y, z)` | vector | soma, subtrai, multiplica e divide; campos x, y, z |
| `v:length()` | número | length2d() ignora a altura |
| `v:dist(other)` | número | dist2d(other) ignora a altura |
| `v:dot(other)` | número |  |
| `v:cross(other)` | vector |  |
| `v:normalized()` | vector |  |
| `v:lerp(other, t)` | vector |  |
| `v:clone()` | vector |  |
| `v:unpack()` | x, y, z |  |
| `v:to_screen()` | x, y \| nil |  |
| `color(r, g, b[, a])` | color | também color("#ffd68c") |
| `color.hsv(h, s, v[, a])` | color | h, s e v de 0 a 1 |
| `c:alpha(a)` | color | a mesma cor com outra transparência |
| `c:alpha_mul(m)` | color |  |
| `c:lerp(other, t)` | color |  |
| `c:to_hex()` | texto |  |
| `c:unpack()` | r, g, b, a |  |
| `math.clamp(v, min, max)` | número |  |
| `math.lerp(a, b, t)` | número |  |
| `math.round(v[, decimals])` | número |  |
