set --local vscodium_paths \
    "/Applications/VSCodium.app/Contents/Resources/app/bin" \
    "$HOME/Applications/VSCodium.app/Contents/Resources/app/bin"

for vscodium_path in $vscodium_paths
    if test -d "$vscodium_path"
        fish_add_path --append --move --global "$vscodium_path"
    end
end
