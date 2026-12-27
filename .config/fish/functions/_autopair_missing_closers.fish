function _autopair_missing_closers --description 'List the closing characters missing from $text' --argument-names text
    set --local grammar '(?sx) (?(DEFINE)
        (?<code_text>    (?: (?&code) | [)}\]] )* )
        (?<code>         (?&escape)
                       | (?&single)
                       | (?&double)
                       | (?&paren)
                       | (?&brace)
                       | (?&slice)
                       | (?&separator) (?&comment)
                       | [^(){}[\]\x27"] )
        (?<escape>       \x5c . )
        (?<single>       \x27 (?&single_text) \x27 )
        (?<single_text>  (?: (?&escape) | [^\x27] )*+ )
        (?<double>       " (?&double_text) " )
        (?<double_text>  (?: (?&escape) | (?&variable) | [^"$] )*+ )
        (?<variable>     \$ (?: (?&paren)
                              | \w++ (?: (?&index) | (?!\[) )
                              | (?![\w(]) ) )
        (?<index>        \[ (?&index_text) \] )
        (?<index_text>   (?: (?&escape) | (?&variable) | (?&double) | [^"$\]] )* )
        (?<paren>        \( (?&comment)?+ (?: (?&code) | [}\]] )*+ \) )
        (?<brace>        \{               (?: (?&code) | [)\]] )*+ \} )
        (?<slice>        \[               (?: (?&code) | [)}]  )*+ \] )
        (?<separator>    [\s;|] | && | [<>] [?&]? )
        (?<comment>      \# [^\n]* )
    )
    \G (?: \A (?&comment)? (?&code_text) )?+
    (?|   \$? (\()   (?&comment)? (?&code_text)
      |       ([{[]) (?&code_text)
      | \$\w+ (\[)   (?&index_text)
      |       (")    (?&double_text)
      |       (\x27) (?&single_text) )'

    string match --all --regex --groups-only -- $grammar "$text" |
        string replace '(' ')' |
        string replace '[' ']' |
        string replace '{' '}'
end
