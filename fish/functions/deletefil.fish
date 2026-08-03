function deletefil -d "Delete files with the specified extensions"
    # Check if the user provided at least one argument
    if test (count $argv) -eq 0
        echo "Please provide at least one extension."
        echo "Example: deletefil jpg png wav"
        return 1
    end

    # Loop through each extension provided
    for ext in $argv
        # Strip out any leading dots just in case you accidentally type ".jpg" instead of "jpg"
        set clean_ext (string replace -r '^\.' '' $ext)

        # Use find to safely locate files (prevents Fish wildcard errors if no files exist)
        set matching_files (find . -maxdepth 1 -name "*.$clean_ext" -type f)

        if test (count $matching_files) -gt 0
            for file in $matching_files
                rm "$file"
                # Print the name without the leading "./" for cleaner output
                echo "Deleted: "(string replace -r '^\./' '' $file)
            end
        else
            echo "No .$clean_ext files found in the current directory."
        end
    end

    echo "Cleanup complete!"
end
