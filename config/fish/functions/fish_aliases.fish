function fish_aliases
    ## SET SOME ALIASES ##

    # shell aliases
    alias clear='printf "\x1bc"'
    alias ls="eza -lah --color=always --icons --group-directories-first"
    alias sudo="doas"
    alias sudovim="doas vim"

    # change the behaviour of mv, cp, rm & ip
    alias mv="mv -i"                                                                              # prompt before overwrite
    alias cp="cp -i"                                                                              # prompt before overwrite
    alias rm="rm -i"                                                                              # prompt before every removal
    alias ip="ip -c"                                                                              # enable colors in ip command
    alias grep="grep --color=auto"                                                                # enable color in grep output
    ## PACKAGE MANAGEMENT ##

    # general package management
    alias i="sudo pacman -S"                                                                      # install an package
    alias r="sudo pacman -Rns"                                                                    # remove an package with dependencies
    alias s="sudo pacman -Ss"                                                                     # search packages
    alias pi="sudo pacman -Sii"                                                                   # show package info
    alias cpkgcache="paccache -rk3 && paccache -ruk0"                                             # clears the pacman cache
    alias clrpkgs="sudo pacman -Rns $(pacman -Qdtq)"                                              # removes unused packages
    alias unlock="sudo rm /var/lib/pacman/db.lck"                                                 # remove pacman lock 

    ## SYSTEM MANAGEMENT ##
    alias update="sudo pacman -Syyu; sudo pacman -Scc"                                            # update system & clear cache
    alias updatepkglist="sudo pacman -Syu"                                                        # update package lists
    alias rlfonts="sudo fc-cache -fv"                                                             # reload the system font cache
    alias microcode="grep . /sys/devices/system/cpu/vulnerabilities/*"                            # check vulnerabilities microcode 
    alias brksymlinks='sudo find / -type d \( -path "/dev" -o -path "/proc" -o -path "/run" -o -path "/sys" \) -prune -o -xtype l -print'
    alias resetdns="resolvectl dns enp7s0 1.1.1.1"

    ## GRUB MANAGEMENT ##
    alias update-grub="sudo grub-mkconfig -o /boot/grub/grub.cfg"                                 # grup update
    alias grub-update="sudo grub-mkconfig -o /boot/grub/grub.cfg"                                 # grup update
    alias install-grub-efi="sudo grub-install --target=x86_64-efi --efi-directory=/boot/efi"      # grub issue 08/2022
   ## MIRROR MANAGEMENT ##
    alias backupmirror="sudo cp /etc/pacman.d/mirrorlist /etc/pacman.d/mirrorlist.bak"            # backup current mirrorlist
    alias restoremirror="sudo cp /etc/pacman.d/mirrorlist.bak /etc/pacman.d/mirrorlist"           # restore backed up mirrorlist
    alias rlmirrors="sudo reflector --verbose --country France,Germany,Poland,Denmark,Belgium --age 12 --protocol https --sort rate --save /etc/pacman.d/mirrorlist && sudo pacman -Syy"

end
