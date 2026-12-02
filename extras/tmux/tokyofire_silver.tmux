#!/usr/bin/env bash

# TokyoFire colors for Tmux

set -g mode-style "fg=#e7e8e6,bg=#34383a"

set -g message-style "fg=#e7e8e6,bg=#34383a"
set -g message-command-style "fg=#e7e8e6,bg=#34383a"

set -g pane-border-style "fg=#34383a"
set -g pane-active-border-style "fg=#e7e8e6"

set -g status "on"
set -g status-justify "left"

set -g status-style "fg=#e7e8e6,bg=#101010"

set -g status-left-length "100"
set -g status-right-length "100"

set -g status-left-style NONE
set -g status-right-style NONE

set -g status-left "#[fg=#0d0d0d,bg=#e7e8e6,bold] #S #[fg=#e7e8e6,bg=#101010,nobold,nounderscore,noitalics]"
set -g status-right "#[fg=#101010,bg=#101010,nobold,nounderscore,noitalics]#[fg=#e7e8e6,bg=#101010] #{prefix_highlight} #[fg=#34383a,bg=#101010,nobold,nounderscore,noitalics]#[fg=#e7e8e6,bg=#34383a] %Y-%m-%d  %I:%M %p #[fg=#e7e8e6,bg=#34383a,nobold,nounderscore,noitalics]#[fg=#0d0d0d,bg=#e7e8e6,bold] #h "
if-shell '[ "$(tmux show-option -gqv "clock-mode-style")" == "24" ]' {
  set -g status-right "#[fg=#101010,bg=#101010,nobold,nounderscore,noitalics]#[fg=#e7e8e6,bg=#101010] #{prefix_highlight} #[fg=#34383a,bg=#101010,nobold,nounderscore,noitalics]#[fg=#e7e8e6,bg=#34383a] %Y-%m-%d  %H:%M #[fg=#e7e8e6,bg=#34383a,nobold,nounderscore,noitalics]#[fg=#0d0d0d,bg=#e7e8e6,bold] #h "
}

setw -g window-status-activity-style "underscore,fg=#c6cdd0,bg=#101010"
setw -g window-status-separator ""
setw -g window-status-style "NONE,fg=#c6cdd0,bg=#101010"
setw -g window-status-format "#[fg=#101010,bg=#101010,nobold,nounderscore,noitalics]#[default] #I  #W #F #[fg=#101010,bg=#101010,nobold,nounderscore,noitalics]"
setw -g window-status-current-format "#[fg=#101010,bg=#34383a,nobold,nounderscore,noitalics]#[fg=#e7e8e6,bg=#34383a,bold] #I  #W #F #[fg=#34383a,bg=#101010,nobold,nounderscore,noitalics]"

# tmux-plugins/tmux-prefix-highlight support
set -g @prefix_highlight_output_prefix "#[fg=#c19a9c]#[bg=#101010]#[fg=#101010]#[bg=#c19a9c]"
set -g @prefix_highlight_output_suffix ""
