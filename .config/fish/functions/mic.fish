function mic --description 'Switch mic input: mic [mac|pods] (no arg toggles)'
    set -l mac "MacBook Pro Microphone"
    set -l pods "Bogdan’s AirPods"
    set -l current (SwitchAudioSource -c -t input)

    switch "$argv[1]"
        case mac m
            set target $mac
        case pods airpods p
            set target $pods
        case ''
            if test "$current" = "$mac"
                set target $pods
            else
                set target $mac
            end
        case '*'
            echo "usage: mic [mac|pods]"
            return 1
    end

    SwitchAudioSource -t input -s "$target" >/dev/null; or return 1
    echo "🎙  input → $target"
end
