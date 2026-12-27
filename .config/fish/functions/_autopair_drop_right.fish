function _autopair_drop_right --description 'Drop $count characters from the end of $text' --argument-names text count
    string match --regex --groups-only -- "(?s)^(.*).{$count}\z" "$text" | string collect
end
