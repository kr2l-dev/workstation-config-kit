function draw_line
    set -l width (math $COLUMNS - 1)

    if not test -n "$width"; or test "$width" -le 0
        set width 79
    end

    printf '%s%s%s\n' \
        (set_color $fish_color_comment) \
        (string repeat -n $width "─") \
        (set_color $fish_color_normal)
end
