#!/bin/bash
set -u

pwd_easy=$(shuf -i 10-15 -n 1)
pwd_medium=$(shuf -i 20-25 -n 1)
pwd_secure=$(shuf -i 30-35 -n 1)

ROUGE='\033[31m'
VERT='\033[32m'
JAUNE='\033[33m'
BLEU='\033[34m'
MAGENTA='\033[35m'
CYAN='\033[36m'
BLANC='\033[37m'
GRAS='\033[1m'
RESET='\033[0m'

printf '\033]11;#0D1B2A\007'
printf '\033]10;#FFFFFF\007'

clear

restaurer_terminal(){
    printf '\033]110\007'
    printf '\033]111\007'
    clear
}

trap restaurer_terminal EXIT
trap 'exit 130' INT

generer_chaine(){
    local string="$1"
    local nombre_de_repetitions="$2"
    local resultat=""
    local random_index
    local i

    [[ -z "$string" ]] && return 1

    for((i = 1; i <= nombre_de_repetitions; i++)); do

        random_index=$(shuf --random-source=/dev/urandom -i "0-$((${#string} - 1 ))" -n 1) || return 1
        resultat+="${string:$random_index:1}"

    done

    printf '%s\n' "$resultat"    

}

generer_password(){
    local longueur="$1"
    local nombre_caractere=$((longueur / 8))
    local reste=$((longueur - nombre_caractere * 7))
    local melange=""

    ascii_lowercase=$(generer_chaine 'abcdefghijklmnopqrstuvwxyz' "$nombre_caractere")
    ascii_uppercase=$(generer_chaine 'ABCDEFGHIJKLMNOPQRSTUVWXYZ' "$nombre_caractere")
    digits=$(generer_chaine '0123456789' "$nombre_caractere")
    ascii_divers_lowercase=$(generer_chaine 'àâäæçéèêëîïôœùûüÿáíóúñöãõìòğışāēīōūǎăơưảạấầẩẫậắằẳẵặẻẽẹếềểễệỉĩịỏọốồổỗộớờởỡợủũụứừửữựýỳỷỹỵ' "$nombre_caractere")
    ascii_divers_uppercase=$(generer_chaine 'ÀÂÄÆÇÉÈÊËÎÏÔŒÙÛÜŸÁÍÓÚÑĀĒĪŌŪÖẞÃÕÌÒĞİŞǍĂƠƯẢẠẤẦẨẪẬẮẰẲẴẶẺẼẸẾỀỂỄỆỈĨỊỎỌỐỒỔỖỘỚỜỞỠỢỦŨỤỨỪỬỮỰÝỲỶỸỴ' "$nombre_caractere")
    cyrillique_lowercase=$(generer_chaine 'абвгдеёжзийклмнопрстуфхцчшщъыьэюяґєіїђјљњћџәғқңөұүһαβγδεζηθικλμνξοπρστυφχψω' "$nombre_caractere")
    cyrillique_uppercase=$(generer_chaine 'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯҐЄІЇЂЈЉЊЋЏӘҒҚҢӨҰҮҺΑΒΓΔΕΖΗΘΙΚΛΜΝΞΟΠΡΣΤΥΦΧΨΩ' "$nombre_caractere")
    symbols_specials=$(generer_chaine '!@#$%^&*()-_+=[]{}:;,.?/<>|~€£¥¢§©®°µ±×÷‰∞≠≤≥√∑∏∫∂∆∇∈∉∩∪≈≡¬' "$reste")

    melange+="$ascii_lowercase$ascii_uppercase"
    melange+="$digits"
    melange+="$ascii_divers_lowercase$ascii_divers_uppercase"
    melange+="$cyrillique_lowercase$cyrillique_uppercase"
    melange+="$symbols_specials"

    melange=$(printf '%s' "$melange" | grep -o . | shuf | tr -d '\n')
    echo "$melange"

}

affichage() {
    clear

    local easy=$(generer_password "$pwd_easy")
    local medium=$(generer_password "$pwd_medium")
    local secure=$(generer_password "$pwd_secure")

    echo -e "${CYAN}"
    echo "╔════════════════════════════════════════════════════════════╗"
    echo "║                  PASSWORD GENERATOR  v1.0                  ║"
    echo "╚════════════════════════════════════════════════════════════╝"
    echo "   Password lenght 10/15 Easy - 20/25 Medium - 30/35 Secure"
    echo -e "${RESET}"

    echo -e "${VERT}${GRAS}${#easy} PASSWORD EASY${RESET}   : $easy"
    echo ""
    echo -e "${JAUNE}${GRAS}${#medium} PASSWORD MEDIUM${RESET} : $medium"
    echo ""
    echo -e "${ROUGE}${GRAS}${#secure} PASSWORD SECURE${RESET} : $secure"
    echo ""
    echo -e "${CYAN}═════════════════════════════════════════════════════════════${RESET}"  
    echo "[R] Regenerate                                       [Q] Quit"
    echo ""
}

affichage

while true; do

    affichage

    read -n 1 -s choix

    case "$choix" in
        r|R)
            continue
            ;;
        q|Q)
            clear
            exit 0
            ;;
    esac

done