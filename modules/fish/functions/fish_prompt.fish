function fish_prompt --description 'Informative prompt'
    set -l last_pipestatus $pipestatus
    set -lx __fish_last_status $status

    set -l is_root false

    if functions -q fish_is_root_user; and fish_is_root_user
        set is_root true
    end

    # [12:34:56]
    set -l time_part \
        (set_color $fish_color_normal)"["(date "+%H:%M:%S")"]"

    # user@host
    set -l user_color $fish_color_user
    if test "$is_root" = true; and test -n "$fish_color_cwd_root"
        set user_color $fish_color_cwd_root
    end

    set -l user_host_part \
        (set_color $user_color)$USER(set_color $fish_color_operator)"@"(set_color $fish_color_host)(prompt_hostname)(set_color $fish_color_normal)

    # /current/path
    set -l path_color $fish_color_cwd
    if test "$is_root" = true; and test -n "$fish_color_cwd_root"
        set path_color $fish_color_cwd_root
    end

    set -l path_part \
        (set_color $path_color)$PWD(set_color $fish_color_normal)

    # [status]
    set -l status_part \
        (__fish_print_pipestatus \
            "[" \
            "]" \
            "|" \
            (set_color $fish_color_status) \
            (set_color --bold $fish_color_status) \
            $last_pipestatus)

    # > or #
    set -l prompt_char "=>"

    if test "$is_root" = true
        set prompt_char "#"
    end
    
    draw_line
    # Final output
    printf '%s %s %s %s%s\n%s ' \
        "$time_part" \
        "$user_host_part" \
        "$path_part" \
        "$status_part" \
        (set_color $fish_color_normal) \
        "$prompt_char"
end
