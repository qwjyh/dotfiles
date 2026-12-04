function zmx-select
    set --local prefix "$ZMX_SESSION_PREFIX"
    set --local display
    
    for line in (zmx list 2>/dev/null)
        # Split into at most 5 fields; the last one keeps any remaining tabs (like `read`)
        set --local fields (string split --max 4 \t -- $line)
        
        set --local name (string replace --regex '^.*?name=' '' -- "$fields[1]")
        set --local pid (string replace --regex '^.*?pid=' '' -- "$fields[2]")
        set --local clients (string replace --regex '^.*?clients=' '' -- "$fields[3]")
        set --local dir (string replace --regex '^.*?start_dir=' '' -- "$fields[5]")
        
        if test -n "$prefix"
            set --local prefix_re '^'(string escape --style=regex -- $prefix)
            string match --quiet --regex -- $prefix_re $name; or continue
            set name (string replace --regex -- $prefix_re '' $name)
        end
        
        set --append display (printf "%-20s  pid:%-8s  clients:%-2s  %s" $name $pid $clients $dir)
    end
    
    set --local output (string join \n -- $display | fzf \
                    --print-query \
                    --expect="ctrl-t" \
                    --height=80% \
                    --reverse \
                    --prompt="zmx> " \
                    --header="Enter: select | Ctrl-T: create new" \
                    --preview='zmx history --vt {1}' \
                    --preview-window=right:60%:follow)
    set --local rc $status
    
    set --local query "$output[1]"
    set --local key "$output[2]"
    set --local selected "$output[3]"
    set --local session_name
    
    if test $key = "ctrl-t" -a -n $query
        set session_name $query
    else if test $rc -eq 0 -a -n "$selected"
        set session_name (string replace --regex '^\s*(\S+).*' '$1' -- $selected)
    else if test -n "$query"
        set session_name $query
    else
        return 130
    end
    
    zmx attach $session_name fish
end
