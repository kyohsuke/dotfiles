function 7zip -a dirName
    function _usage
        echo "[Usage] 7zip <DirName>"
        exit 1
    end

    if command -vq 7z
        if test "" = "$dirName"
            _usage
        end

        set -f baseName (basename $dirName)
        echo "$baseName"

        if test "." = "$baseName"
            _usage
        end

        7z a -t7z -mx=9 -m0=LZMA2:d=1g:fb=273:mf=bt4:mc=1000 -mmt=2 -ms=1024g "$baseName.7z" "$baseName" \
            '-xr!.DS_Store' \
            '-xr!.Spotlight-V100' \
            '-xr!.Trashes' \
            '-xr!.fseventsd' \
            '-xr!.TemporaryItems' \
            '-xr!.DocumentRevisions-V100' \
            '-xr!.apdisk' \
            '-xr!__MACOSX'
        return $status
    else
        echo "[Error] 7z not installed"
        echo "[Info] if you installed homebrew, use `brew install sevenzip`"
        exit 1
    end
end
