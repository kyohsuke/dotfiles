function un7zip -a fileName
    if command -vq 7z
        if not test -f "$fileName"
            echo "[Usage] un7zip <FileName>"
            return 1
        end
        7z x "$fileName"
        return $status
    else
        echo "[Error] 7z not installed."
        echo "[Info] if you installed homebrew, use `brew install sevenzip`"
        return 1
    end
end
