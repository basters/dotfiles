if status is-interactive
    fish_config theme choose "Tomorrow Night Bright"
    if type -q mise
        mise activate fish | source
    end
end
