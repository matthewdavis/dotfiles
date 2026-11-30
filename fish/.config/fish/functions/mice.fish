function mice --description 'Show, back up or restore G502 X / G502 X PLUS onboard profiles (via g502-profiles)'
    set -l tool $HOME/.local/bin/g502-profiles
    set -l data_dir $HOME/.local/share/g502-profiles
    set -l known_good $data_dir/known-good.json

    set -l cmd show
    set -q argv[1]; and set cmd $argv[1]
    set -l extra $argv[2..-1]
    set -l args

    switch $cmd
        case show
            set args show $extra
            # keep colour when piped, e.g. `mice | less -R`
            isatty stdout; or set -a args --color
        case save
            set -l file $data_dir/snapshot-(date +%F-%H%M%S).json
            set -q extra[1]; and set file $extra[1]
            set args save $file
        case check write
            set -l file $known_good
            set -q extra[1]; and set file $extra[1]
            set args $cmd $file
        case -h --help help
            echo "usage: mice [show]            decode both mice (default)"
            echo "       mice save [FILE]       snapshot profiles (default: $data_dir/snapshot-<date>.json)"
            echo "       mice check [FILE]      compare mice against FILE (default: known-good.json)"
            echo "       mice write [FILE]      restore FILE onto the mice, with read-back verify"
            return 0
        case '*'
            echo "mice: unknown command '$cmd' (try: mice help)" >&2
            return 1
    end

    if test "$cmd" = write
        read -l -P "Write $args[2] to both mice? [y/N] " answer
        string match -qi y -- $answer; or return 1
    end

    sudo -v; or return 1
    set -l was_active 0
    systemctl is-active -q ratbagd; and set was_active 1
    test $was_active = 1; and sudo systemctl stop ratbagd
    sudo python3 -I $tool $args
    set -l rc $status
    test $was_active = 1; and sudo systemctl start ratbagd
    # snapshots are written by root; hand them back
    test "$cmd" = save; and test -f $args[2]; and sudo chown (id -u):(id -g) $args[2]
    return $rc
end
