# fzf->nemo [QUERY]
ff() (
  file_explorer='nemo {1}'
  fzf --ansi  \
      --bind "enter:become:$file_explorer" \
      --bind "ctrl-o:execute:$file_explorer" \
      --bind 'alt-a:select-all,alt-d:deselect-all,ctrl-/:toggle-preview' \
      --delimiter : \
      --preview 'batcat --style=full --color=always {}' \
      --preview-window '~4,+{2}+4/3,<80(up)' \
      --query "$*"
)
