function _autopair_handle_set_line --description 'Remember the line before a key changes it' --argument-names left right
    printf %s "$left" "$right"
end
