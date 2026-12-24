alias vim='nvim'

alias glow='glow -p'

alias fzf='fzf --preview="batcat --style=full --color=always {}" --preview-window "~4,+{2}+4/3,<80(up)"'

alias storage='df -h -x devtmpfs -x tmpfs'

alias ll='ls -lah'
alias tr='tree -h'

alias newnote='vim $(printf %s "note_wkg_" $(date "+%Y%m%d-%I.%M%p") ".md")'

alias claer='clear'

#scripts
scripts_dir='$HOME/.bash_wkg/scripts'
alias tm="$scripts_dir/tmux_new_or_attach.sh"
alias gbacc_2fasta="$scripts_dir/ncbi_data/efetch_ByGenBank_Acc.sh"
alias targz="$scripts_dir/multi_targz.sh"
