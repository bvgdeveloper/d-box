# Alias для ll и цветного ls
alias ll='ls -la --color=auto'
alias ls='ls --color=auto'
alias l='ls -l --color=auto'

# Цветной Devilbox-style Prompt: belvgdeveloper@php-8.3 in /var/www/html $
PHP_VER=$(php -r "echo PHP_MAJOR_VERSION.'.'.PHP_MINOR_VERSION;")
export PS1="\[\e[1;31m\]belvgdeveloper\[\e[0m\]@\[\e[1;32m\]php-${PHP_VER}-dbox\[\e[0m\] in \[\e[1;34m\]\w\[\e[0m\] \$ "

# ASCII Баннер d-box
if [ -z "$DBOX_BANNER_SHOWN" ]; then
export DBOX_BANNER_SHOWN=1


  # Каждая ячейка превращается в блок 4×4 точки.
  # Две соседние ячейки дают штрих толщиной примерно 8 точек.
  SCALE=1

   D=(
    "111111000"
    "111111100"
    "110000110"
    "110000011"
    "110000011"
    "112000011"
    "110000011"
    "110000110"
    "111111100"
    "111111000"
  )

  M=(
    "000000"
    "000000"
    "000000"
    "000000"
    "222222"
    "111111"
    "000000"
    "000000"
    "000000"
    "000000"
  )

  B=(
    "111111000"
    "111111100"
    "110000110"
    "110000110"
    "111111100"
    "111111100"
    "110000110"
    "110000110"
    "111111100"
    "111111000"
  )

  O=(
    "001111100"
    "011111110"
    "110000011"
    "110000011"
    "110000011"
    "110000011"
    "110000011"
    "110000011"
    "011111110"
    "001111100"
  )

  X=(
    "1100000022"
    "1110000122"
    "0111001110"
    "0011111100"
    "0001111000"
    "0001111000"
    "0011111100"
    "0111001110"
    "1110000111"
    "1100000011"
  )

# Удваивает каждую вторую колонку строки: ширина букв вырастет примерно в 1,5 раза
widen_row() {
  local src="$1" out="" ch
  for ((j = 0; j < ${#src}; j++)); do
    ch="${src:j:1}"
    out+="$ch"
    if (( j % 2 == 0 )); then
      out+="$ch"
    fi
  done
  printf '%s' "$out"
}

ROWS=10
for ((r = 0; r < ROWS; r++)); do
  line="$(widen_row "${D[r]}")00$(widen_row "${M[r]}")00$(widen_row "${B[r]}")00$(widen_row "${O[r]}")00$(widen_row "${X[r]}")"

  # Сдвиг верхних строк вправо даёт наклон
  shift=$(( ROWS - 1 - r ))
  printf "%${shift}s" ""

  for ((i = 0; i < ${#line}; i++)); do
    case "${line:i:1}" in
      1) printf '\033[1;32m■\033[0m' ;;
      2) printf '\033[1;33m■\033[0m' ;;
      *) printf ' ' ;;
    esac
  done
  printf '\n'
done


echo -e "\033[0;36m--------------------------------------------------------------------------------\033[0m"

echo -e "\033[0;32m             Welcome to BelVG d-box Development Environment\033[0m"
echo -e "\033[0;36m--------------------------------------------------------------------------------\033[0m"
echo -e " \033[1;33mPHP Version:\033[0m $(php -r 'echo PHP_VERSION;') | \033[1;33mComposer:\033[0m $(composer -V 2>/dev/null | awk '{print $3}')"
echo -e " \033[1;33mWorking Dir:\033[0m /var/www/html (All your projects are here)"
echo -e "\033[0;36m--------------------------------------------------------------------------------\033[0m"
fi

# --- nvm / Node.js ---
export NVM_DIR="/home/www-data/.nvm"
export NVM_NODEJS_ORG_MIRROR="https://unofficial-builds.nodejs.org/download/release"
[ -s /usr/local/share/nvm/nvm.sh ] && . /usr/local/share/nvm/nvm.sh
# Если версия по умолчанию уже установлена — подключаем её при входе в шелл
nvm ls default >/dev/null 2>&1 && nvm use default >/dev/null 2>&1

# Полная очистка экрана и истории прокрутки
alias clear='printf "\033[H\033[2J\033[3J"'
bind -x '"\C-l": printf "\033[H\033[2J\033[3J"'
# Пересчитывать размер окна после каждой команды
shopt -s checkwinsize