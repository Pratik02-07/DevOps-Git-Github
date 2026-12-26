#!/usr/bin/env bash

if [[ $# != 1 || ! -f $1 || ! -r $1 ]]; then
    echo "Usage: bash $0 /path/to/access.log" >&2
    exit 2
fi

# Common and combined logs put the request between the first pair of quotes.
awk -F'"' '
function top_five(title, counts,    i, key, best) {
    print "\n" title
    for (i = 1; i <= 5; i++) {
        best = ""
        for (key in counts)
            if (best == "" || counts[key] > counts[best])
                best = key
        if (best == "") break
        printf "%6d  %s\n", counts[best], best
        delete counts[best]
    }
}
{
    if ($1 !~ /^[^ ]+ [^ ]+ [^ ]+ \[[^]]+\] $/ ||
        $2 !~ /^[^ ]+ [^ ]+ HTTP\/[0-9.]+$/ ||
        $3 !~ /^ [0-9][0-9][0-9] /) {
        skipped++
        next
    }

    split($1, client, " ")
    split($2, request, " ")
    sub(/\?.*/, "", request[2])
    clients[client[1]]++
    pages[request[2]]++
    total++
    if ($3 ~ /^ 404 /) missing++
}
END {
    printf "Requests: %d\n404 errors: %d\nSkipped lines: %d\n", total, missing, skipped
    top_five("Top pages", pages)
    top_five("Top client IPs", clients)
}' < "$1"
