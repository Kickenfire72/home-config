# Env Varaibles
export USER_NAME='saura'
export PROJECTS_DIRECTORY="/c/Users/${USER_NAME}/projects/"
export HOME_CONFIG_DIRECTORY="/c/Users/${USER_NAME}/home-config/"

export HISTSIZE=20000
export HISTFILESIZE=20000
export PROMPT_COMMAND='history -a'
export LOG4J_OUTPUT_FORMAT="text"

# Colors
CR='\[\e[0;31m\]'
CG='\[\e[0;32m\]'
CY='\[\e[0;33m\]'
CB='\[\e[0;34m\]'
CW='\[\e[0m\]'
CO='\[\e[38;5;208m\]'

# Bash Options
shopt -s expand_aliases
shopt -s histappend

export PS1TYPE=0
export BASE_PS1="${CG}[${CW}\A${CG}] mehdi${CW} \W ${CG}>${CW} "
export PS1=$BASE_PS1

export FZF_DEFAULT_OPTS='--no-height --reverse'

export GITLAB_PRIVATE_TOKEN=""

# Sources
source $HOME_CONFIG_DIRECTORY/.bash_alias
source $HOME_CONFIG_DIRECTORY/.inputrc
source $HOME_CONFIG_DIRECTORY/.bashrc-scripts/fzf/completion.bash
source $HOME_CONFIG_DIRECTORY/.bashrc-scripts/fzf/key-bindings.bash

# Env Varaibles
export HISTSIZE=20000
export HISTFILESIZE=20000
export PROMPT_COMMAND='history -a'
export LOG4J_OUTPUT_FORMAT="text"

export PS1TYPE=0
export BASE_PS1="${CG}[${CW}\A${CG}] mehdi${CW} \W${CY}\$(__git_ps1) ${CG}>${CW} "
export PS1=$BASE_PS1

export FZF_DEFAULT_OPTS='--no-height --reverse'
 
# FZF functions
function browse() {
    directory=`ls --color=never -d $1/* | fzf`
    if [ -z "$directory" ]; then
     directory=$1
    fi
    cd "$directory";
}

function colorpal() {
     echo -e "${CR} [Test] ${CG} [Test] ${CY} [Test] ${CB} [Test] ${CW} [Test] ${CO} [Test]"
}

function forall() {
     command_to_run="$1"

     for dir in ./*/; do
          if [ -d "$dir" ]; then
               echo "Running '$command_to_run' in directory: $dir"
               (cd "$dir" && eval "$command_to_run")
          fi
     done
}

# ------------- scripts fzf (ctrl-r), alt-c, ctrl-t(files)
function include() {
    [[ -f "$1" ]] && source "$1"
}

# Random 
export TERM="screen-256color"
export ANSICON=true
export EDITOR="code"
export KUBE_EDITOR="code --wait"
