if status is-interactive
    # Commands to run in interactive sessions can go here
end

fish_config theme choose "Dracula Official"

# ------------------------------------------------------------
# PATH manage in /usr/local
fish_add_path -g /usr/local/nvim-linux64/bin
fish_add_path -g /usr/local/.cargo/bin
fish_add_path -g /usr/local/cuda-11.3/bin 
fish_add_path -g /usr/local/MATLAB/R2022a/bin
fish_add_path -g /usr/local/texlive/2024/bin/x86_64-linux
fish_add_path -g /usr/local/Telegram
fish_add_path -g ~/.local/bin

# ------------------------------------------------------------
# Common PATH variables
# Research workspace
set -gx CATKIN_WS ~/Development/catkin_ws
set -gx RESEARCH_HOME ~/Research
set -gx RESEARCH_CODE $RESEARCH_HOME/01_code

# Large shared data on SSD
set -gx RESEARCH_DATA /mnt/dual_os_disk/Research_Database
set -gx DATASET_DIR $RESEARCH_DATA/01_datasets_original
set -gx DATASET_CUT_DIR $RESEARCH_DATA/02_datasets_derived
set -gx EXP_OUTPUT_DIR $RESEARCH_DATA/03_experiment_outputs

# ------------------------------------------------------------
# alias settings
alias ls='logo-ls'
alias la='logo-ls -A'
alias ll='logo-ls -al'

alias vim='nvim'
alias vi='nvim'
alias v='nvim'

alias ai-dev='kitty --session ~/.config/kitty/sessions/ai-dev.conf'
alias cm='mkdir build && cd build && cmake ..'
alias recm='cd .. && rm -rf build && mkdir build && cd build && cmake ..'
alias omyd-ros='~/Development/catkin_ws_docker/scripts/dev.sh'
alias bmyd-ros='~/Development/catkin_ws_docker/scripts/build_ws.sh'

alias cdcat='cd ~/Development/catkin_ws'

alias iec='sudo tailscale up --exit-node="iec-nas.taild6cb20.ts.net"'
alias iecc='sudo tailscale set --exit-node='
alias si='ssh iec-lab'

# Research T7 backup
alias tsevendry='$HOME/Research/98_tools_and_templates/backup_scripts/backup_research_to_t7.fish --dry-run'
alias tsevensync='$HOME/Research/98_tools_and_templates/backup_scripts/backup_research_to_t7.fish'

# Research Google Drive backup
alias gdry='$HOME/Research/98_tools_and_templates/backup_scripts/gdrive_backup_dryrun.fish'
alias gsync='$HOME/Research/98_tools_and_templates/backup_scripts/gdrive_backup_sync.fish'

# Alias for pyboard development
alias pyb-repl='~/.local/bin/mpremote connect /dev/ttyACM0 repl'
alias pyb-reset='~/.local/bin/mpremote connect /dev/ttyACM0 reset'
alias pyb-put='~/.local/bin/mpremote connect /dev/ttyACM0 fs cp main.py :main.py'
alias pyb-run='~/.local/bin/mpremote connect /dev/ttyACM0 fs cp main.py :main.py; and ~/.local/bin/mpremote connect /dev/ttyACM0 reset'

# ------------------------------------------------------------
# ros settings
source ~/.config/fish/ros/rosfish_noetic_patched
bass source /opt/ros/noetic/setup.bash

# Allow normal file path completion for rosrun arguments after package + executable.
complete -c rosrun \
  -n 'test (count (commandline -opc)) -ge 4' \
  -F

# ------------------------------------------------------------
# pyenv init
set -gx PYENV_ROOT $HOME/.pyenv
if test -d $PYENV_ROOT/bin
    fish_add_path -g $PYENV_ROOT/bin
end
if type -q pyenv
    pyenv init - fish | source
end

# ------------------------------------------------------------
# conda init
# !! Contents within this block are managed by 'conda init' !!
# if test -f $HOME/miniconda3/bin/conda
#     eval $HOME/miniconda3/bin/conda "shell.fish" "hook" $argv | source
# else
#     if test -f "$HOME/miniconda3/etc/fish/conf.d/conda.fish"
#         source "$HOME/miniconda3/etc/fish/conf.d/conda.fish"
#     else
#         set -x PATH "$HOME/miniconda3/bin" $PATH
#     end
# end
# 
# if test -d $HOME/miniconda3/bin
#     fish_add_path -m $HOME/miniconda3/bin
# end

# -----------------------------------------------------------
