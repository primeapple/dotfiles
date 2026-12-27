function _autopair_erase_key_bindings --description 'Erase the key bindings autopair added'
    bind --user | while read --tokenize --list tokens
        argparse --stop-nonopt M= m= -- $tokens[2..] || continue
        string match --quiet -- '_autopair_*' $argv[2..] || continue
        bind --erase $argv_opts $argv[1]
    end
end
