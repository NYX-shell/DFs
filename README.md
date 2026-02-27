# DFs (Dotfiles)

An Wrapper script that help manage dotfiles with git and lazygit(optional).

# Requirement

* git
* lazygit(optional)

# Installation

Clone this project and run the install.sh.

```Bash
git clone https://github.com/NYX-shell/DFs && ./DFs/install.sh
```

# On-going

* custom git config
* custom lazygit config
* uninstall script

# Usage

Use dotfiles as git(or lazygit).

## dotfiles init

after install,
It important to use bare repo to avoid conflict:

```Bash
git init --bare $HOME/.dotfiles
```

Alternatively,

```Bash
dotfiles init
```

this command will auto generate the whitelist format .gitignore in $HOME directory, if you dont have one.

## dotfiles clone

replicated on new system:

```Bash
git clone --bare <git-repo-url> $HOME/.dotfiles
dotfiles checkout
dotfiles config --local status.showUntrackedFiles no
dotfiles restore $HOME/.gitignore
```

alternatively,

```Bash
dotfiles clone <git-repo-url>
```

## dotfiles management

Whitelist will automaticlly generated in "~/.gitignore" if you use "dotfiles init" command:

```gitignore
*
!.gitignore
!.config/
.config/*
```

Add your dotfiles to whitelist, with following format:

```gitignore
!.config/nvim       # whitelist neovim config dir
!.config/nvim/**    # whitelist everything in it

!.zshrc             # whitelist zshrc
```

## git-frontend support(optional)

If you have lazygit/gitui installed, you can run:

```Bash
# -L | --Lazy
dotfiles -L [lazygit-arg]
# -T | --Tui
dotfiles -T [gitui-arg]
```

following argurment will pass to lazygit/gitui.

## help page

Also use "-h" flag to get help:

```Bash
HOSTNAME$ dotfiles -h
```

It will print some thing like this:

```Text
*dotfiles help page*

...

OPTIONS:
...

COMMANDS:
...

```
