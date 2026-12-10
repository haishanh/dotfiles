function prompt_hostname --description 'short hostname for the prompt'
  printf '%s<>()' (string replace -r -- '\..*' '' "$hostname")
end
