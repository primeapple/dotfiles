function _autopair_handle_insertion --description 'Close a pair, or move past a closing character' --argument-names left right old_line
    set --local line "$left$right"
    set --local old_left (_autopair_drop_right "$old_line" (string length -- "$right"))
    set --local left_closers (_autopair_missing_closers "$left")
    set --local old_left_closers (_autopair_missing_closers "$old_left")

    set right (string split --no-empty '' -- "$right")

    if test (count $left_closers) -gt (count $old_left_closers)
        if _autopair_is_separator $right[1..2] ||
                test "$right[1]" = "$old_left_closers[-1]"
            if ! contains -- $left_closers[-1] $right ||
                    test (count (_autopair_missing_closers "$line")) -gt \
                        (count (_autopair_missing_closers "$old_line"))
                set --prepend right $left_closers[-1]
            end
        end
    else if test (count $left_closers) -lt (count $old_left_closers)
        if test "$right[1]" = "$old_left_closers[-1]"
            set --erase right[1]
        end
    end

    printf %s "$left" $right
end
