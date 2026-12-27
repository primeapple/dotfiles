function _autopair_is_separator --description 'Test if a character ends a word' --argument-names character next
    switch "$character"
        case '' ' ' \t \n ';' '|' '<' '>'
            true
        case '&'
            _autopair_is_separator "$next"
        case '*'
            false
    end
end
