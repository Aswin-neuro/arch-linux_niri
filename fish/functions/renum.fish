function renum
    set dir "."
    set force_random 0
    set desc 0

    for arg in $argv
        switch $arg
            case --random
                set force_random 1
            case --desc
                set desc 1
            case '*'
                set dir $arg
        end
    end

    set files (find "$dir" -maxdepth 1 -name "*.mp4" -print0 | string split0)

    if test (count $files) -eq 0
        echo "No .mp4 files found in $dir"
        return 1
    end

    set all_have_num 1
    for f in $files
        set base (basename $f .mp4)
        if not string match -qr '\d+[)\s]*$' $base
            set all_have_num 0
            break
        end
    end

    set sorted
    if test $force_random -eq 1; or test $all_have_num -eq 0
        set sorted (printf "%s\0" $files | shuf -z | string split0)
    else
        set nums
        set paths
        for f in $files
            set base (basename $f .mp4)
            set num (string match -r '(\d+)[)\s]*$' $base | tail -1)
            set nums $nums $num
            set paths $paths $f
        end

        # Write index file, sort it, read back order
        set tmpcsv (mktemp)
        for i in (seq (count $nums))
            echo "$nums[$i] $i"
        end | sort -n >$tmpcsv

        for line in (cat $tmpcsv)
            set idx (string split ' ' $line)[2]
            set sorted $sorted $paths[$idx]
        end

        if test $desc -eq 1
            set sorted (printf "%s\n" $sorted | tac)
        end

        rm $tmpcsv
    end

    set tmpdir (mktemp -d "$dir/renum_tmp_XXXX")

    set i 1
    for f in $sorted
        echo "$f -> $dir/$i.mp4"
        mv -- $f "$tmpdir/$i.mp4"
        set i (math $i + 1)
    end

    for f in (find "$tmpdir" -name "*.mp4" -print0 | string split0)
        mv -- $f "$dir/"
    end
    rmdir "$tmpdir"

    echo "Done. Renamed "(math $i - 1)" files."
end
