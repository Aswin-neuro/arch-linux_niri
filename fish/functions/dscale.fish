function dscale --description 'Downscale and compress video using ffmpeg'
    # Check if a file was provided
    if test (count $argv) -eq 0
        echo "Usage: dscale <video_file>"
        return 1
    end

    set input_file $argv[1]

    # Extract the filename without the extension
    set base_name (string replace -r '\.[^.]+$' '' $input_file)

    # Force the output extension to .mp4 so H.264 always works
    set output_file "$base_name _dscale.mp4"

    echo "Compressing '$input_file' -> '$output_file'..."

    # Run ffmpeg (Notice the quotes around variables to protect spaces!)
    ffmpeg -i "$input_file" -vf "scale=-2:720" -c:v libx264 -crf 28 -preset fast "$output_file"

    echo "Done! Saved as '$output_file'"
end
