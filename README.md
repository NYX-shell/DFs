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

# Usage

Use dotfiles as git(or lazygit).

## dotfiles init

after install,
It important to use bare repo to avoid conflict:

```Bash
git init --bare $HOME/.dotfiles
```

alternatively,

```Bash
dotfiles init
```

## dotfiles clone

replicated on new system:

```Bash
git clone --bare <git-repo-url> $HOME/.dotfiles
dotfiles checkout
dotfiles config --local status.showUntrackedFiles no
```

alternatively,

```Bash
dotfiles clone <git-repo-url>
```

## dotfiles management

For now you need to manaully manage your .gitignore file in $HOME/.gitignore
