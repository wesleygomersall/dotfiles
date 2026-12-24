alias vim='nvim'

alias glow='glow -p'

alias fzf='fzf --preview="batcat --style=full --color=always {}" --preview-window "~4,+{2}+4/3,<80(up)"'

alias storage='df -h -x devtmpfs -x tmpfs'

alias ll='ls -lah'
alias tr='tree -h'

alias newnote='vim $(printf %s "note_wkg_" $(date "+%Y%m%d-%I.%M%p") ".md")'

alias claer='clear'

#scripts
alias tm="$HOME/.local/bin/tmux_new_or_attach.sh"
alias gbacc_2fasta="$HOME/.local/bin/ncbi_data/efetch_ByGenBank_Acc.sh"
alias targz="$HOME/.local/bin/multi_targz.sh"
