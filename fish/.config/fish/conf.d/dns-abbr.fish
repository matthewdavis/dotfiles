# DNS lookups via doggo (host replacement; dig kept for protocol debugging)
abbr -a --position command host doggo
abbr -a rdns 'doggo --short --reverse'   # reverse lookup: rdns 1.1.1.1
abbr -a dmx 'doggo MX'                   # mail records: dmx example.com
