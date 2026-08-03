function conv
    if test (count $argv) -eq 0
        echo "Usage: conv <input1> [input2] ..."
        return 1
    end

    for input in $argv
        if not test -f "$input"
            echo "Error: File not found: $input"
            continue
        end

        set base (string replace -r '\.[^.]+$' '' "$input")
        set output "$base"_dn.mov

        echo "Converting: $input → $output"

        ffmpeg -i "$input" \
            -c:v dnxhd \
            -profile:v dnxhr_sq \
            -pix_fmt yuv422p \
            -c:a pcm_s16le \
            "$output" \
            && echo "Done: $output" \
            || echo "Failed: $input"

        echo
    end
end
