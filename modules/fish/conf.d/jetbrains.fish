set --local jetbrains_toolbox_scripts "$HOME/Library/Application Support/JetBrains/Toolbox/scripts"

if test -d "$jetbrains_toolbox_scripts"
    fish_add_path --append --move --global "$jetbrains_toolbox_scripts"
end
