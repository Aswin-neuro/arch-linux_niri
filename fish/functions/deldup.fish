function deldup -d "Delete duplicate files in the current directory, matching content and extension"
    # 1. Determine the hashing tool (handles both Linux and macOS natively)
    set -l hash_cmd
    if type -q sha256sum
        set hash_cmd sha256sum
    else if type -q shasum
        set hash_cmd shasum -a 256
    else
        echo "Error: Neither 'sha256sum' nor 'shasum' is installed."
        return 1
    end

    set -l seen_files
    set -l deleted_count 0

    # 2. Loop through all visible files in the current directory
    for file in *
        # Skip directories and only process regular files
        if test -f "$file"
            # Extract the hash (split the command output by space and take the first element)
            set -l hash ($hash_cmd "$file" | string split " ")[1]
            
            # Extract the extension (e.g., '.jpg') using Fish's built-in path tool
            set -l ext (path extension "$file")
            
            # Create a unique signature combining the content hash and the extension
            set -l file_key "$hash|$ext"
            
            # 3. Check if we have seen this exact signature before
            if contains -- "$file_key" $seen_files
                echo "Deleting duplicate: $file"
                rm -- "$file"
                set deleted_count (math $deleted_count + 1)
            else
                # Record the signature so future matches are deleted
                set -a seen_files "$file_key"
            end
        end
    end
    
    echo "Done. Removed $deleted_count duplicate file(s)."
end
