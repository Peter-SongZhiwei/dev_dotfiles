function run --description 'Print a command with shell quoting, then execute it'
    test (count $argv) -gt 0; or return 1
    echo + (string escape -- $argv)
    $argv
end
