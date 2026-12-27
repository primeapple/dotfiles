function _autopair_handle_complete --description 'Take out the closing characters before Tab completes' --argument-names left right token
    set --local closers

    if test (count (_autopair_missing_closers "$left$right")) -eq \
            (math (count (_autopair_missing_closers "$left")) - (string length -- "$right"))
        switch "$right"
            case '"*'
                if set --local variable (string match --regex -- '\x5c*\$\w*\z' "$left")
                    if complete --do-complete $variable | string length --quiet
                        set closers $right
                        set right
                    end
                end
            case '}*'
                if _autopair_missing_closers "$token" | string length --quiet
                    set closers $right
                    set right
                end
        end
    end

    string join0 -- "$left$right" $closers
end
