function _autopair_handle_deletion --description 'Delete both characters of an empty pair' --argument-names left right old_line
    set --local old_left (_autopair_drop_right "$old_line" (string length -- "$right"))
    set --local left_closers (_autopair_missing_closers "$left")
    set --local old_left_closers (_autopair_missing_closers "$old_left")

    set right (string split --no-empty '' -- "$right")

    while test (count $old_left_closers) -gt (count $left_closers) &&
            test "$right[1]" = "$old_left_closers[-1]"
        set --erase old_left_closers[-1]
        set --erase right[1]
    end

    printf %s "$left" $right
end
