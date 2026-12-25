# sunshine.cc lua

Documentação, exemplos e biblioteca de scripts Lua do menu sunshine.cc.

- **Site:** https://owlx001.github.io/Sunshine-luadocs/ (português e inglês; `?lang=pt` ou `?lang=en` no endereço escolhe o idioma)
- **Referência:** [api.md](api.md)
- **Exemplos:** [scripts/](scripts)

## Começar

1. Abra o menu e vá em **Scripts**.
2. Escreva um nome e clique em **+**. O editor abre com um script pronto para mexer.
3. `F5` salva e roda. `Ctrl+S` só salva. `Ctrl+Espaço` completa o nome das funções.
4. As opções criadas com `ui.*` aparecem na página do script.

Os arquivos ficam em `%APPDATA%\velocity\lua`. Imagens vão em `images`, fontes em `fonts`.

```lua
local enabled = ui.checkbox("enabled", true)

callbacks.add("paint", function()
  if not enabled:get() then return end
  render.text(20, 200, "hello, " .. client.username(), color(255, 214, 140), "o")
end)
```

## Instalar pelo menu

Em **Scripts → library**, escreva `OWLx001/Sunshine-luadocs` e clique em **open**. O menu lê o `index.json` da raiz. Serve também para qualquer outro repositório público que tenha esse arquivo.

## Mudar as opções do menu

[options.md](options.md) tem o nome de cada opção que um script pode ler ou mudar. `menu.override` troca o valor só enquanto o script está ligado: o perfil do usuário continua como estava.

## Usar com um agente de IA (MCP)

Em **Scripts → mcp**, ligue "aceitar agentes" e copie o comando para o Claude Code ou o JSON para o Cursor e outros. O agente passa a ler a referência, escrever, carregar e testar scripts com o jogo aberto.

Vem desligado, só aceita conexões do próprio computador e pede um token. Não compartilhe o que você copiou: o token vai junto.

## Colocar um script aqui

1. Ponha o arquivo em `scripts/`, com o cabeçalho:
   ```lua
   -- @author seu nome
   -- @version 1.0
   -- @description o que ele faz, em uma linha
   ```
2. Em `en.json`, ponha a descrição em inglês ao lado da descrição em português. Sem isso, o site em inglês mostra a original.
3. Rode `python tools/build.py`.
4. Mande o commit com o script e com os arquivos gerados (`index.json`, `data.js`, `api.md`).

Leia o código antes de instalar um script de outra pessoa: ele pode mudar as opções do seu menu e mandar comandos ao console.
