function conv2mp3 -d "Converts any audio file to 320kbps MP3"
    # Check if ffmpeg is installed
    if not command -v ffmpeg > /dev/null
        echo "Error: ffmpeg is not installed. Please install it first."
        return 1
    end

    # Use provided arguments, or default to a massive list of audio formats
    set -l files $argv
    if test (count $files) -eq 0
        set files *.{flac,wav,opus,m4a,aac,ogg,oga,wma,aiff,alac,ape,mka,dts,ac3} 2>/dev/null
    end

    # Exit if no matching files are found
    if test (count $files) -eq 0
        echo "No audio files found to convert."
        return 0
    end

    # Loop through and convert each file
    for file in $files
        if test -f "$file"
            # Skip the file if it is already an MP3
            if string match -qi "*.mp3" "$file"
                echo "Skipping: '$file' is already an MP3."
                continue
            end

            # Strip the original extension and add .mp3
            set -l basename (string replace -r '\.[^\.]+$' '' "$file")
            set -l output_file "$basename.mp3"

            # Skip if the output file already exists
            if test -f "$output_file"
                echo "Skipping: '$output_file' already exists."
                continue
            end

            echo "Converting: $file -> $output_file"
            
            # Execute ffmpeg conversion
            ffmpeg -v warning -stats -i "$file" -b:a 320k "$output_file"
        end
    end
    
    echo "All conversions complete!"
end
