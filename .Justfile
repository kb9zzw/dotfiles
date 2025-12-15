commit MSG:
  git commit -am "{{MSG}}"

push REMOTE='origin' REF='main':
  git push {{REMOTE}} {{REF}}

pull REMOTE='origin' REF='main':
  git pull {{REMOTE}} {{REF}}

