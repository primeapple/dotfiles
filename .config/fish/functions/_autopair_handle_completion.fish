function _autopair_handle_completion --description 'Put back the closing characters Tab took out' --argument-names left right old_line closers
    if test (count (_autopair_missing_closers "$left$right")) -lt \
            (count (_autopair_missing_closers "$old_line"))
        set closers (string sub --start 2 -- "$closers")
    end

    printf %s "$left" $closers "$right"
end
