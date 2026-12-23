#!/usr/bin/env bash
check_site() {
    local site="$1"

    if curl -fsS --max-time 10 -o /dev/null "https://$site"; then
        echo "$(date '+%F %T') UP   $site"
    else
        echo "$(date '+%F %T') DOWN $site"
        return 1
    fi
}

if [ "$#" -eq 0 ]; then
 echo "Usage: $0 SITE..."
 exit 2
fi

failed=0
 
for site in "$@"; do
  
  check_site "$site" || failed=1

done

exit "$failed"
