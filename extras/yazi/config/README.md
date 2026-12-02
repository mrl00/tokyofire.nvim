# Minha configuração do Yazi

Configuração personalizada para **Yazi 26.9.1**, com tema de fogo, barra lateral de navegação, painéis informativos e scripts para imagens.

## Interface

### Tema de fogo

- Separadores `` e `` na barra de status, nas abas e no indicador de seleção.
- Paleta carvão e brasas em cobre, laranja e dourado definida em `theme.toml`, alinhada à Waybar e ao Superfile.
- Ícones dependem de uma **Nerd Font** configurada no terminal.

### Painéis com contornos

Cada painel tem seu próprio contorno com cantos retos, usando a cor de borda do tema.

O layout principal tem proporção `2:4:3`:

1. Barra lateral.
2. Arquivos da pasta atual.
3. Prévia.

Pressione **`T`** para ampliar/restaurar a prévia. O painel informativo inferior permanece disponível.

### Barra lateral

Substitui o painel da pasta pai e mantém uma lista de locais para navegação:

- **Locais:** Home e Lixeira.
- **Favoritos:** Pictures, Downloads e Projects, quando essas pastas existem.
- **Unidades:** sistema e outras unidades montadas, filtrando montagens internas.
- **Outras pastas:** demais diretórios visíveis do HOME, em ordem alfabética.

A localização atual recebe destaque, inclusive quando a navegação está em uma subpasta. A pasta `Containers` usa o ícone Docker ``.

#### Navegação

| Ação | Atalho ou gesto |
| --- | --- |
| Abrir uma pasta | Clique na lateral |
| Rolar a lateral | Roda do mouse sobre ela |
| Dar foco à lateral | `Alt+b` |
| Escolher uma entrada | `j` / `k` ou setas para baixo/cima |
| Abrir e voltar à lista principal | `Enter` |
| Cancelar o foco | `Esc` |
| Atualizar locais e abrir menu de navegação | `gb` |

A navegação por teclado ignora cabeçalhos e acompanha a seleção com rolagem automática. Se a lateral estiver oculta pela prévia ampliada, restaure com `T` antes de usar `Alt+b`.

**Unidades removíveis:** pendrives, cartões e discos externos aparecem depois de montados. Use `gb` para atualizar a lista. A configuração não monta/desmonta dispositivos nem detecta automaticamente sua conexão.

**Lixeira:** abre `${XDG_DATA_HOME:-$HOME/.local/share}/Trash/files`. É uma visualização dos arquivos da Lixeira local; restauração ao caminho original e agregação de lixeiras de outras unidades não estão implementadas.

Os favoritos fixos da lateral são independentes dos bookmarks descritos abaixo.

### Painel informativo inferior

Faixa horizontal acima da barra de status, dividida em três blocos:

| Bloco | Conteúdo |
| --- | --- |
| Disco | Dispositivo, ponto de montagem, barra percentual, espaço usado, livre e total da pasta atual |
| Metadados | Nome, tipo, tamanho, permissões e modificação do item selecionado ou sob o cursor |
| Clipboard | Operação de copiar/recortar, quantidade e nomes dos itens atualmente copiados/recortados no Yazi |

- Com múltiplos itens selecionados, exibe quantidade de arquivos/pastas e soma do tamanho dos arquivos. O conteúdo das pastas não entra nessa soma.
- O clipboard acompanha `y`, `x` e `Y`; não é um histórico nem o clipboard de texto do sistema.
- Listas grandes de itens copiados mostram os primeiros nomes e a quantidade restante.
- Os dados de disco são consultados com `df`, de forma assíncrona, ao trocar de pasta ou durante uma atualização visual com cache vencido (10 segundos). Não há consulta contínua em segundo plano.
- A altura se adapta ao terminal; em terminais muito baixos, o painel inferior é ocultado.

## Atalhos personalizados

| Atalho | Ação |
| --- | --- |
| `gp` | Ir para `~/Pictures` |
| `gd` | Ir para `~/Downloads` |
| `gj` | Ir para `~/Projects` |
| `gb` | Atualizar e escolher um local da lateral |
| `Alt+b` | Navegar pela lateral com o teclado |
| `T` | Ampliar/restaurar a prévia |
| `ba` + letra | Salvar a pasta atual em um bookmark |
| `'` + letra | Abrir um bookmark |
| `bd` | Escolher um bookmark para remover |
| `Enter` | Abrir projeto no Neovim, entrar em pasta comum ou abrir arquivo |
| `Alt+s` | Abrir scripts para a imagem ou vídeo sob o cursor |

As combinações como `gp` e `ba` são sequências de teclas. Em `'w`, pressione o apóstrofo e depois `w`, sem `+`.

## Bookmarks persistentes

Plugin: `dedukun/bookmarks`.

Exemplo:

1. Entre na pasta desejada.
2. Pressione `ba`, depois `w`.
3. Navegue para outra pasta.
4. Pressione `'`, depois `w`, para voltar.

Configurado em `init.lua` para salvar **a pasta atual** e persistir todos os bookmarks entre sessões. O plugin usa o estado DDS do Yazi, normalmente em `~/.local/state/yazi/.dds`.

### Correção de compatibilidade

O plugin instalado usava `ya.mgr_emit`, incompatível com esta versão. As chamadas de navegação em `plugins/bookmarks.yazi/main.lua` foram corrigidas para `ya.emit`.

Ao atualizar o pacote, confira se a versão recebida já incorpora essa correção: uma atualização pode substituir a alteração local.

## Enter inteligente para projetos

Plugin local: `project-enter`.

- **Pasta reconhecida como projeto:** executa `nvim .` com a pasta como diretório de trabalho.
- **Pasta comum:** entra nela dentro do Yazi.
- **Arquivo:** mantém a abertura configurada normalmente.

Para entrar em qualquer pasta de projeto sem abrir o Neovim, use **`l`** ou **seta para a direita**.

A detecção procura arquivos indicadores diretamente na pasta escolhida:

| Ecossistema | Exemplos de indicadores |
| --- | --- |
| Rust | `Cargo.toml` |
| Go | `go.mod`, `go.work` |
| Java / Spring | `pom.xml`, `build.gradle`, `build.gradle.kts`, `settings.gradle`, `settings.gradle.kts`, `build.xml` |
| JavaScript / TypeScript | `package.json`, `deno.json`, `deno.jsonc` |
| Python | `pyproject.toml`, `setup.py`, `requirements.txt` |
| PHP / Ruby / Elixir | `composer.json`, `Gemfile`, `mix.exs` |
| Dart / Flutter | `pubspec.yaml` |
| C / C++ | `CMakeLists.txt`, `meson.build` |
| Zig / Swift | `build.zig`, `Package.swift` |
| .NET | `*.csproj`, `*.fsproj`, `*.sln`, `*.slnx` |

Não há busca recursiva: uma pasta que apenas contém vários projetos continua sendo uma pasta comum. Os padrões usam `**/` porque o filtro do Yazi compara caminhos completos.

## Scripts contextuais para imagens e vídeos

Plugin local: `image-scripts`.

1. Posicione o cursor sobre uma imagem ou vídeo.
2. Pressione **`Alt+s`**.
3. Em imagens, pressione **`f`** para gerar a imagem de Fastfetch; em vídeos,
   pressione **`a`** para criar uma cópia sem áudio.

O tipo real do arquivo é verificado com `file --mime-type` **antes** de mostrar o menu. Arquivos que não são imagens nem vídeos recebem um aviso de que não há scripts disponíveis. A operação usa o arquivo sob o cursor, não a seleção em lote.

### Script Fastfetch

Equivalente ao comando:

```sh
magick "$IMAGEM" -background none -resize '220x500^' -gravity Center \
  "$(dirname -- "$IMAGEM")/$(uuidgen | cut -d'-' -f5)-resized.png"
```

- Salva a PNG na mesma pasta da imagem de origem.
- Usa o último segmento de um UUID, seguido de `-resized`, como nome.
- Preserva a imagem original.
- Notifica o caminho da imagem criada ou um erro de execução.
- Passa os argumentos diretamente aos programas, suportando espaços nos caminhos.

**Dimensões:** `220x500^` preserva a proporção e dimensiona para cobrir essa área. Sem `-extent`, não há recorte para dimensões exatas: uma imagem quadrada, por exemplo, resulta em `500x500`.

## Vídeo sem áudio

Opção `a` do menu `Alt+s` no plugin `image-scripts`.

Posicione o cursor sobre um vídeo e pressione **`Alt+s`**, depois **`a`**. O plugin verifica se o
MIME é `video/*` usando `file`, depois chama `ffmpeg` para copiar os fluxos
sem recodificar e excluir os de áudio. Salva no mesmo diretório:
`video.mp4` → `video-noaudio.mp4`. Para nomes sem extensão, usa `.mkv`.

O original é preservado e um destino existente não é sobrescrito. O contêiner
original precisa aceitar os fluxos restantes; se não aceitar, o FFmpeg informa
o erro. A ação vale apenas para o arquivo sob o cursor.

## Integração com Zsh

Já havia uma função `y()` em `~/.config/zsh/.zshrc` que inicia o Yazi usando `--cwd-file` e muda o diretório do shell ao sair.

Use:

```sh
y
```

Ao sair com `q`, o terminal fica na pasta navegada. `Q` encerra sem atualizar essa pasta. `Ctrl+z` suspende o Yazi; `fg` no shell retoma a sessão.

## Estrutura dos arquivos

```text
.
├── init.lua                 # Inicialização das personalizações
├── keymap.toml              # Atalhos
├── package.toml             # Pacotes gerenciados pelo ya
├── theme.toml               # Cores e separadores
├── vfs.toml                 # Serviços remotos (nenhum configurado)
├── yazi.toml                # Layout, abertura de arquivos e prévias
└── plugins/
    ├── bookmarks.yazi/      # Bookmarks persistentes; correção local
    ├── toggle-pane.yazi/    # Ampliação/restauração da prévia
    ├── project-enter.yazi/  # Enter inteligente
    ├── panel-borders.yazi/  # Contornos dos painéis
    ├── sidebar.yazi/        # Barra lateral e navegação
    ├── info-panel.yazi/     # Disco, metadados e clipboard
    └── image-scripts.yazi/  # Scripts Fastfetch e cópia de vídeo sem áudio
```

`panel-borders` usa o componente criado por `sidebar`; mantenha a ordem de inicialização presente em `init.lua`.

## Dependências

Além do Yazi e do utilitário `ya`:

| Programa | Uso |
| --- | --- |
| `nvim` | Abertura de projetos |
| `df` (GNU coreutils) | Informações do disco |
| `file` | Validação do tipo de imagem |
| `magick` (ImageMagick) | Transformação das imagens |
| `ffmpeg` | Cópia de vídeos removendo as faixas de áudio |
| `uuidgen` | Nomes aleatórios para imagens geradas |
| Nerd Font | Ícones e separadores |

As buscas já configuradas também usam `fd`, `rg`, `fzf` e `zoxide`.

## Aplicar alterações e consultar ajuda

Feche e reabra o Yazi após editar os plugins Lua ou a configuração.

- **`F1` ou `~`:** abre a ajuda de atalhos.
- **`f` dentro da ajuda:** filtra os comandos.
- **`Esc`:** limpa o filtro ou fecha a ajuda.

As personalizações de interface usam APIs Lua do Yazi 26.9.1. Ao atualizar o Yazi, verifique os plugins locais, especialmente os que alteram `Root` e `Tab`.

As mudanças realizadas no Kitty são independentes e não fazem parte desta configuração.
