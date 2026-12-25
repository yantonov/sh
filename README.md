### some useful shell scripts and settings

#### Usage

[[platform]]/dotfiles directory can be attached using [dot](https://github.com/yantonov/dot) tool

It's assumed that there is a fixed order to apply settings (create symlinks to config files):  
1. common nix settings  
2. os settings (mac/linux/windows)  
3. specific working environment settings  

(1), (2) are stored in this repo  
(3) can be stored elsewhere

#### Install tools

Run `make install-prosecraft` to clone Prosecraft into `~/Development/git/cli/prosecraft` and run its `make install` target.
