function dl --description 'Download remote files to ~/tmp'
    test (count $argv) -gt 0; or return 1
    mkdir -p ~/tmp; and scp -- $argv ~/tmp/
end
