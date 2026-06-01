if status is-interactive
    # Commands to run in interactive sessions can go here
    alias ls="eza"
end

if test -x ~/bin
    fish_add_path --prepend --move --global ~/bin
end


set --global fish_color_autosuggestion FFC473
set --global fish_color_cancel --reverse
set --global fish_color_command FF9400
set --global fish_color_comment A63100
set --global fish_color_cwd green
set --global fish_color_cwd_root red
set --global fish_color_end FF4C00
set --global fish_color_error FFDD73
set --global fish_color_escape 00a6b2
set --global fish_color_gray
set --global fish_color_history_current --bold
set --global fish_color_host FFBD22
set --global fish_color_host_remote F98DFF
set --global fish_color_keyword
set --global fish_color_normal --reset
set --global fish_color_operator 00a6b2
set --global fish_color_option
set --global fish_color_param FFC000
set --global fish_color_quote BF9C30
set --global fish_color_redirection BF5B30
set --global fish_color_search_match white --bold --background=brblack
set --global fish_color_selection white --bold --background=brblack
set --global fish_color_status red
set --global fish_color_user brgreen
set --global fish_color_valid_path --underline=single
set --global fish_pager_color_background
set --global fish_pager_color_completion --reset
set --global fish_pager_color_description B3A06D
set --global fish_pager_color_prefix --bold --underline=single
set --global fish_pager_color_progress brwhite --bold --background=cyan
set --global fish_pager_color_secondary_background
set --global fish_pager_color_secondary_completion
set --global fish_pager_color_secondary_description
set --global fish_pager_color_secondary_prefix
set --global fish_pager_color_selected_background --background=brblack
set --global fish_pager_color_selected_completion
set --global fish_pager_color_selected_description
set --global fish_pager_color_selected_prefix
