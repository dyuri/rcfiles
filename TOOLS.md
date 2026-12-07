# Tools of choice

- xonsh
- qtile (<= i3 + polybar)
- rofi w/ rofi-emoji
- kitty
- neovim
- exa (alias ll), lsd
- ~prettyping~ + mtr + trippy
- [sping](https://github.com/LambdaBytes/sping) - even better than prettyping
- bat (maybe moar)
- ov (pager, less)
- tmux => ? zellij
- fzf
- fd
- rg (<= ag)
- mpv (<= mplayer)
- httpie => xh, httpx[cli]
- duf (<= df)
- dust, erdtree (<= du)
- procs (<= ps)
- gotop/bottom/glances (<= htop)
- powerline => oh-my-posh
- neofetch
- wpgtk (<= pywal)
- flameshot
- chafa
- msgcat --color=test
- wuzz
- hyperfine - time
- vhs (programmed) OR asciinema + svg-term-cli OR terminalizer
- [pastel](https://github.com/sharkdp/pastel) -> repacolors
- direnv
- sidem - env file editor
- vifm => nnn | spf (superfile) ?
- repassh
- termscp (scp)
- croc - file transfer
- doggo <= dog <= drill (<= nslookup, dig)
- fx (<= jq) - json query
- gron - json grep
- [jid](https://github.com/simeji/jid) - interactive json query
- jc - json convert
- bitwise - bitwise calculator
- theme.sh
- uni - unicode query
- marktext - (typora isn't free anymore) - markdown editor
- leaf (<= glow) - markdown reader
- hexyl - colored hex viewer (imhex is the ultimate tool, but it's an overkill)
  - => hexapoda? it's too new yet
- fq - jq for binary files
- lg (lazygit) (<= gitui)
- podman (<= docker)
- hetty - debug HTTP MITM proxy
- tproxy - tcp MITM proxy
- codext - encoding/decoding whatever
- systeroid (<= sysctl)
- sampler, wtfutil - text dashboard
- mprocs - multi process runner
- ali - http performance
- gomuks - matrix client
- viddy - watch alternative
- visidata - data visualisation
- lnav - log navigator/viewer
- caddy - `python -m http.server` replacement
- bandwhich - bandwidth monitor
- gpxsee, routeconverter - GPX view / edit
- ttyd - share terminal over web
- andcli - (+ aegis) 2FA TOTP
- popsicle - pendrive iso
- slides (https://github.com/maaslalani/slides) - markdown presentation
- parcellite - clipboard manager widget
- clipboard (https://github.com/Slackadays/clipboard) - custom clipboard manager
- harlequin (https://harlequin.sh/) - sql client
- lazysql - sql client
- [sqlmux](https://github.com/kackerx/sqlmux/) - sql/redis tui client
- kooha - screen recorder
- toolong - log viewer/merger
- netscanner - scan local networks
- omm - task / todo list
- lazyjournal - tui for journalctl
- jjui - tui for jj (https://github.com/idursun/jjui)
- chiko - grpc terminal client (https://github.com/felangga/chiko)
- delta, difftastic - diff viewer (diff-so-fancy)
- mergiraf - context aware git (and jj) merge tool
- systemd-manager-tui - tui for systemd
- [noodle](https://noodlerest.dev/), resterm, bruno, hoppscotch - API client (alternative to postman)
- atuin - shell history manager
- witr - why is that running
- lsoff - open ports (https://github.com/yutat23/lsoff)
- prox (https://github.com/craigderington/prox) - process manager (pm2, supervisor alternative)
- [?] nono - access restrictions for AI agents (https://github.com/always-further/nono)
- sesh - session management (tmux + zoxide + ...)
- netwatch (netwatch-tui) - network monitor
- quien - whois TUI
- [?] herdr (<= tmux)
- ~iwe~: markdown note-taking app with backlinks and graph view (obsidian alternative) => silverbullet
- qmd (https://github.com/tobi/qmd) - markdown search
- nox (https://github.com/kernelstub/Nox) - vulnerablity scan
- oyui (https://github.com/emilien-jegou/oyui) - jj diffeditor
- caligula - USB image writer
- broot - directory navigation (https://dystroy.org/broot/)
- flyline - bash readline replacement (https://github.com/HalFrgrd/flyline)
- getmd - convert "many things" to markdown (https://github.com/Nano-Collective/get-md)
- linecast - terminal based weather/map/weather radar (https://github.com/ashuttl/linecast)
- veet (https://github.com/swadhinbiswas/veet) - remove "veet" (unused packages, logs, cache files, etc) from your system
- [xdgctl](https://github.com/mitjafelicijan/xdgctl) - manage xdg-open applications from the terminal
- [ttl](https://github.com/lance0/ttl) - traceroute replacement (better than mtr)
- [termix](https://github.com/Termix-SSH/Termix) - server management tool
- [tui-tools](https://tui.tools/) - various tui tools
- [zest](https://github.com/thebanri/limoni/tree/main/cmd/zest) - terminal log viewer
- [tstrip](https://github.com/dip-bash/tstrip) - scrollable tiling terminal multiplexer (niri like tmux)
- [remmina](https://remmina.org/) - remote desktop client (RDP, VNC, SSH)
- [minutes](https://useminutes.app/) - meeting transcription and note-taking tool

## AI/LLM
- pi coding agent - https://github.com/earendil-works/pi https://pi.dev/
  - pi-rtk-optimizer
  - pi-emote
  - pi-searxng
  - @vanillagreen/pi-tool-renderer
- rtk - https://github.com/rtk-ai/rtk

Emojis: noto-fonts-emoji (check github, tweetdeck) or ttf-joypixels

## UI
- niri
- noctalia (shell)

## Arch / Manjaro

- install [yay](https://github.com/Jguer/yay)

### Check packages that are not needed:
```
$ pacman -Qdtq
```

```
yay -S neovim ripgrep fd bat tmux exa wezterm rofi-emoji glances gotop figlet lolcat
```

## Python

- rich
- ruff
- rye
- uv (!)

## Notes

- use `pipx` for python tools
- except for `poetry`, use the official install method there

## Video interpolation

```
ffmpeg \
  -i input.mp4 \
  -crf 10 \
  -vf "minterpolate=fps=60:mi_mode=mci:mc_mode=aobmc:me_mode=bidir:vsbmc=1" \
  output.60fps.mp4
```

