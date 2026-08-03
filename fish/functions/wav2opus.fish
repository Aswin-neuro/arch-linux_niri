function wav2opus -d "Convert all .wav files to maximum-quality .opus (512kbps)"
    for file in *.wav
        if test -f "$file"
            set basename (basename "$file" .wav)
            set outfile "$basename.opus"
            echo "Encoding maximum-fidelity Opus (512kbps): $file -> $outfile"

            # -b:a 320k pushes Opus to audiophile levels
            # Change to 512k if you want the absolute hard limit for stereo
            ffmpeg -y -v warning -i "$file" -c:a libopus -b:a 512k "$outfile"
        else
            echo "No .wav files found in the current directory."
        end
    end
    echo "opus conversions complete!"
end
