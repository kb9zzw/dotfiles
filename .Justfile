[no-cd]
commit MSG:
  git commit -am "{{MSG}}"

[no-cd]
push REMOTE='origin' REF='main':
  git push {{REMOTE}} {{REF}}

[no-cd]
pull REMOTE='origin' REF='main':
  git pull {{REMOTE}} {{REF}}
