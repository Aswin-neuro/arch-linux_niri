function ueba2wav -d "Convert all .ueba files to .wav and delete originals"
    for file in *.ueba
        if test -f "$file"
            set basename (basename "$file" .ueba)
            set outfile "$basename.wav"
            echo "Converting and deleting original: $file -> $outfile"

            # The '; and rm' ensures the .ueba is ONLY deleted if vgmstream succeeds
            vgmstream-cli -o "$outfile" "$file"; and rm "$file"
        else
            echo "No .ueba files found in the current directory."
        end
    end
    echo "conversions complete and original .ueba files removed!"
end
