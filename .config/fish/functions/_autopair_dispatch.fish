function _autopair_dispatch --description "Run a message's handler on the command line" --argument-names message
    commandline --search-field >/dev/null && return

    set --local token
    set --local left
    set --local right

    switch $message
        case insertion
            commandline --showing-suggestion && return
        case complete
            commandline --paging-mode && return
            set token "$(commandline --current-token --cut-at-cursor)"
        case completion
            commandline --paging-mode && return
    end

    set --local cursor (commandline --cursor)

    string match --quiet --regex -- "(?s)^(?<left>.{$cursor})(?<right>.*)\n\z" (
        commandline | string collect --no-trim-newlines
    )

    set --global _autopair_model (
        _autopair_handle_$message "$left" "$right" $token $_autopair_model |
            string split0
    )

    if test "$_autopair_model[1]" != "$left$right"
        commandline --replace -- "$_autopair_model[1]"
        commandline --cursor $cursor
    end
end
