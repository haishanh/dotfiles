function v
  set -l files (fzf -m)
  and nvim $files
end
