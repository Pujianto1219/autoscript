#!/bin/bash
# ████████╗░█████╗░██╗░░██╗░█████╗░██╗░░░██╗██████╗░███╗░░██╗
# ╚══██╔══╝██╔══██╗██║░██╔╝██╔══██╗██║░░░██║██╔══██╗████╗░██║
# ░░░██║░░░██║░░██║█████═╝░██║░░██║╚██╗░██╔╝██████╔╝██╔██╗██║
# ░░░██║░░░██║░░██║██╔═██╗░██║░░██║░╚████╔╝░██╔═══╝░██║╚████║
# ░░░██║░░░╚█████╔╝██║░╚██╗╚█████╔╝░░╚██╔╝░░██║░░░░░██║░╚███║
# ░░░╚═╝░░░░╚════╝░╚═╝░░╚═╝░╚════╝░░░░╚═╝░░░╚═╝░░░░░╚═╝░░╚══╝

rm -rf "$0" 2>/dev/null

Green="\e[92;1m"
GREEN="\e[92;1m"
RED="\033[31m"
OK="${Green}[OK]\033[0m "
EROR="${RED}[ERROR]\033[0m "
YELLOW="\033[33m"
BLUE="\033[36m"
FONT="\033[0m"
GREENBG="\033[42;37m"
REDBG="\033[41;37m"
ERROR="${RED}[ERROR]${FONT}"
GRAY="\e[1;30m"
NC='\e[0m'
red='\e[1;31m'
green='\e[0;32m'

apt update -y && apt install -y curl at
IP=$( curl -sS ipv4.icanhazip.com )
clear
echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e "\E[40;1;37m      INFORMATION AUTOSCRIPT PREMIUM      \E[0m"
echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e "Developer   : Gemilang Kinasih (${GREEN}Latest Edition${NC})"
echo -e "Copyright   : ${GREEN}Gemilang Kinasih $(date +%Y)${NC}"
echo -e "Os Support  : Debian & Ubuntu OS All Versions"
echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e ""
sleep 3

if [[ $( uname -m | awk '{print $1}' ) == "x86_64" ]]; then
    echo -e "Supports your OS ( ${green}$( uname -m )${NC} )"
else
    echo -e "Does not Support your OS ( ${YELLOW}$( uname -m )${NC} )"
    exit 1
fi

if [[ $( cat /etc/os-release | grep -w ID | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/ID//g' ) == "ubuntu" ]]; then
    echo -e "${OK}Supports your OS ( ${green}$( cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g' )${NC} )"
elif [[ $( cat /etc/os-release | grep -w ID | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/ID//g' ) == "debian" ]]; then
    echo -e "${OK}Supports your OS ( ${green}$( cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g' )${NC} )"
else
    echo -e "${EROR}Does not Support your OS ( ${YELLOW}$( cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g' )${NC} )"
    exit 1
fi

if [[ $IP == "" ]]; then
    echo -e "${EROR}IP Address ( ${YELLOW}Not Detected${NC} )"
else
    echo -e "${OK}IP Address ( ${green}$IP${NC} )"
fi

echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e ""
read -p "$( echo -e "Press ${GRAY}[ ${NC}${green}Enter${NC} ${GRAY}]${NC} For Starting Installation")"

if [ "${EUID}" -ne 0 ]; then
		echo "Need root permission for script installation"
		exit 1
fi

if [ "$(systemd-detect-virt)" == "openvz" ]; then
		echo "OpenVZ is not supported"
		exit 1
fi

clear
MYIP=$(curl -sS ipv4.icanhazip.com)
apt install ruby -y
gem install lolcat
apt install wondershaper -y

# LINK REPO
REPO="https://raw.githubusercontent.com/Pujianto1219/autoscript/main/"
start=$(date +%s)

secs_to_human() {
echo "Installation time : $((${1} / 3600)) hours $(((${1} / 60) % 60)) minute's $((${1} % 60)) seconds"
}

function print_ok() {
echo -e "${OK} ${BLUE} $1 ${FONT}"
}

function print_install() {
clear
echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e "$1"
echo -e "\e[33m──────────────────────────────────────────\033[0m"
sleep 2
}

function print_error() {
clear
echo -e "${ERROR} ${REDBG} $1 ${FONT}"
}

function print_success() {
if [[ 0 -eq $? ]]; then
clear
echo -e "\e[33m──────────────────────────────────────────\033[0m"
echo -e "$1 Success"
echo -e "\e[33m──────────────────────────────────────────\033[0m"
sleep 2
fi
}

function is_root() {
if [[ 0 == "$UID" ]]; then
    print_ok "Root user Start installation process"
else
    print_error "The current user is not the root user, please switch to the root user and run the script again"
fi
}

function first_setup(){
print_install "Create Direktori Xray"
mkdir -p /etc/xray
curl -s ipv4.icanhazip.com > /etc/xray/ipvps
touch /etc/xray/domain
mkdir -p /var/log/xray
chown www-data:www-data /var/log/xray
chmod +x /var/log/xray
touch /var/log/xray/access.log
touch /var/log/xray/error.log
mkdir -p /var/lib/kyt >/dev/null 2>&1
tanggal=`date -d "0 days" +"%d-%m-%Y - %X" `
OS_Name=$( cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/PRETTY_NAME//g' | sed 's/=//g' | sed 's/"//g' )
Kernel=$( uname -r )
Arch=$( uname -m )
IP=$( curl -s ipv4.icanhazip.com )
timedatectl set-timezone Asia/Jakarta
echo iptables-persistent iptables-persistent/autosave_v4 boolean true | debconf-set-selections
echo iptables-persistent iptables-persistent/autosave_v6 boolean true | debconf-set-selections
print_success "Create Direktori Xray"
}

function nginx_install() {
if [[ $(cat /etc/os-release | grep -w ID | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/ID//g') == "ubuntu" ]]; then
    print_install "Setup nginx For OS Is $(cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g')"

    sudo apt-get install nginx -y 
elif [[ $(cat /etc/os-release | grep -w ID | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/ID//g') == "debian" ]]; then
    print_success "Setup nginx For OS Is $(cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g')"  
    apt -y install nginx 
else
    echo -e "Your OS Is Not Supported ( ${YELLOW}$(cat /etc/os-release | grep -w PRETTY_NAME | head -n1 | sed 's/=//g' | sed 's/"//g' | sed 's/PRETTY_NAME//g')${FONT} )"

fi
}

function haproxy_install() {
clear
OS_ID=$(grep -w ID /etc/os-release | cut -d'=' -f2 | tr -d '"')
OS_NAME=$(grep -w PRETTY_NAME /etc/os-release | cut -d'=' -f2 | tr -d '"')
if [[ "$OS_ID" == "ubuntu" ]]; then

print_install "Setup Haproxy For $OS_NAME"
sudo apt update
sudo apt install haproxy -y
if wget -q -O /tmp/haproxy.new "https://raw.githubusercontent.com/Pujianto1219/autoscript/main/files/haproxy" && [ -s /tmp/haproxy.new ] && head -c 4 /tmp/haproxy.new 2>/dev/null | grep -q $'\x7fELF'; then
mv -f /tmp/haproxy.new /usr/sbin/haproxy
chmod 0755 /usr/sbin/haproxy
else
rm -f /tmp/haproxy.new
fi

LIBLUA_DEB="liblua5.3-0_5.3.3-1.1ubuntu2_amd64.deb"
LIBLUA_URL="http://archive.ubuntu.com/ubuntu/pool/main/l/lua5.3/$LIBLUA_DEB"

if ! dpkg -s liblua5.3-0 &>/dev/null; then
[ ! -f "$LIBLUA_DEB" ] && wget -q "$LIBLUA_URL"
sudo dpkg -i "$LIBLUA_DEB"
rm -rf "$LIBLUA_DEB"
fi

LIBSSL_DEB="libssl1.1_1.1.1f-1ubuntu2_amd64.deb"
LIBSSL_URL="http://archive.ubuntu.com/ubuntu/pool/main/o/openssl/$LIBSSL_DEB"

if ! dpkg -s libssl1.1 &>/dev/null; then
[ ! -f "$LIBSSL_DEB" ] && wget -q "$LIBSSL_URL"
sudo dpkg -i "$LIBSSL_DEB"
rm -rf "$LIBSSL_DEB"
fi

LIBPCRE_DEB="libpcre3_8.39-12ubuntu0.1_amd64.deb"
LIBPCRE_URL="http://archive.ubuntu.com/ubuntu/pool/main/p/pcre3/$LIBPCRE_DEB"

if ! dpkg -s libpcre3 &>/dev/null; then
[ ! -f "$LIBPCRE_DEB" ] && wget -q "$LIBPCRE_URL"
sudo dpkg -i "$LIBPCRE_DEB"
rm -rf "$LIBPCRE_DEB"
fi

sudo ldconfig

clear
print_success "Haproxy For OS $OS_NAME"
elif [[ "$OS_ID" == "debian" ]]; then

print_install "Setup Haproxy For $OS_NAME"
sudo apt update
sudo apt install haproxy -y
if wget -q -O /tmp/haproxy.new "https://raw.githubusercontent.com/Pujianto1219/autoscript/main/files/haproxy" && [ -s /tmp/haproxy.new ] && head -c 4 /tmp/haproxy.new 2>/dev/null | grep -q $'\x7fELF'; then
mv -f /tmp/haproxy.new /usr/sbin/haproxy
chmod 0755 /usr/sbin/haproxy
else
rm -f /tmp/haproxy.new
fi

LIBLUA_DEB="liblua5.3-0_5.3.6-1+deb11u1_amd64.deb"
LIBLUA_URL="http://archive.debian.org/debian/pool/main/l/lua5.3/$LIBLUA_DEB"

if ! dpkg -s liblua5.3-0 &>/dev/null; then
[ ! -f "$LIBLUA_DEB" ] && wget -q "$LIBLUA_URL"
sudo dpkg -i "$LIBLUA_DEB"
rm -rf "$LIBLUA_DEB"
fi

LIBSSL_DEB="libssl1.1_1.1.1n-0+deb10u6_amd64.deb"
LIBSSL_URL="http://archive.debian.org/debian-security/pool/updates/main/o/openssl/$LIBSSL_DEB"

if ! dpkg -s libssl1.1 &>/dev/null; then
[ ! -f "$LIBSSL_DEB" ] && wget -q "$LIBSSL_URL"
sudo dpkg -i "$LIBSSL_DEB"
rm -rf "$LIBSSL_DEB"
fi

LIBPCRE_DEB="libpcre3_8.39-12_amd64.deb"
LIBPCRE_URL="http://archive.debian.org/debian/pool/main/p/pcre3/$LIBPCRE_DEB"

if ! dpkg -s libpcre3 &>/dev/null; then
[ ! -f "$LIBPCRE_DEB" ] && wget -q "$LIBPCRE_URL"
sudo dpkg -i "$LIBPCRE_DEB"
rm -rf "$LIBPCRE_DEB"
fi

sudo ldconfig

clear
print_success "Haproxy For OS $OS_NAME"
else
echo -e "Your OS ($OS_NAME) is not supported."
exit 0
fi
}

function settings_debconf() {
clear
print_install "Settings Debconf Configurations"
export DEBIAN_FRONTEND=noninteractive
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/layout select English"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/variant select English"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/optionscode string"
debconf-set-selections <<<"console-setup console-setup/charmap47 select UTF-8"
debconf-set-selections <<<"console-setup console-setup/codeset47 select Guess optimal character set"
debconf-set-selections <<<"dropbear dropbear/enable_syslog boolean true"
debconf-set-selections <<<"cryptsetup cryptsetup/confirm boolean true"
debconf-set-selections <<<"cryptsetup cryptsetup/compat boolean true"

echo iptables-persistent iptables-persistent/autosave_v4 boolean true | debconf-set-selections
echo iptables-persistent iptables-persistent/autosave_v6 boolean true | debconf-set-selections
clear
print_success "Debconf Configurations Settings Successfully"
}

function base_package() {
clear
print_install "Install Required Packages"
apt update -y
apt install sudo -y
sudo apt-get clean all
apt install -y debconf-utils
apt install -y debconf-utils dos2unix p7zip-full at -y
apt-get remove --purge ufw firewalld -y
apt-get remove --purge exim4 -y
apt-get autoremove -y
apt install -y --no-install-recommends software-properties-common
echo iptables-persistent iptables-persistent/autosave_v4 boolean true | debconf-set-selections
echo iptables-persistent iptables-persistent/autosave_v6 boolean true | debconf-set-selections
sudo DEBIAN_FRONTEND=noninteractive apt-get -y install iptables iptables-persistent netfilter-persistent libxml-parser-perl squid screen curl jq bzip2 gzip coreutils zip unzip net-tools sed bc apt-transport-https build-essential dirmngr libxml-parser-perl lsof openvpn easy-rsa fail2ban tmux squid dropbear socat cron bash-completion ntpdate xz-utils apt-transport-https chrony pkg-config bison make git speedtest-cli p7zip-full zlib1g-dev python-is-python3 python3-pip build-essential nginx p7zip-full squid libcurl4-openssl-dev
sudo apt-get autoclean -y >/dev/null 2>&1
sudo apt-get -y --purge remove unscd >/dev/null 2>&1
sudo apt-get -y --purge remove samba* >/dev/null 2>&1
sudo apt-get -y --purge remove bind9* >/dev/null 2>&1
sudo apt-get -y remove sendmail* >/dev/null 2>&1
apt autoremove -y >/dev/null 2>&1
print_success "Install Required Packages"
}

function pasang_domain() {
    clear
    print_install "Install Subdomain Server"
    clear
    echo -e ""
    echo -e "▒█▀▀▄ ▒█▀▀▀█ ▒█▀▄▀█ ░█▀▀█ ▀█▀ ▒█▄░▒█ ░░ ▒█░▒█ ▒█▀▀█\033[0m" 
    echo -e "▒█░▒█ ▒█░░▒█ ▒█▒█▒█ ▒█▄▄█ ▒█░ ▒█▒█▒█ ▀▀ ▒█░▒█ ▒█▄▄█\033[0m" 
    echo -e "▒█▄▄▀ ▒█▄▄▄█ ▒█░░▒█ ▒█░▒█ ▄█▄ ▒█░░▀█ ░░ ░▀▄▄▀ ▒█░░░\033[0m"
    echo -e "\e[33m───────────────────────────────────────────────────\033[0m"
    echo -e "1. Use Your Domain - Gunakan Domain Sendiri $NC"
    echo -e "2. Use Domain Otomatis - Gunakan Domain Otomatis $NC"
    echo -e "\e[33m───────────────────────────────────────────────────\033[0m"
    echo -e ""

    while true; do
        read -rp "Input 1 or 2 / Pilih 1 atau 2 : " dns
        if [[ -z "$dns" ]]; then
            echo "Input kosong, harap pilih yang benar."
            continue
        fi

        if [[ "$dns" == "1" ]]; then
            while true; do
                read -rp "Enter Your Domain / masukan domain : " dom
                dom=$(printf '%s' "$dom" | tr -d '[:space:]' | sed -E 's#^https?://##I; s#/.*$##' | tr '[:upper:]' '[:lower:]')
                if [[ -z "$dom" ]] || ! [[ "$dom" =~ ^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$ ]]; then
                    echo "Format domain tidak valid, masukkan domain yang benar (contoh: vpn.domain.com)."
                else
                    ns_dom="ns.${dom}"
                    mkdir -p /etc/xray /etc/slowdns /var/lib/kyt
                    printf '%s\n' "$dom" > /root/scdomain
                    printf '%s\n' "$dom" > /etc/xray/scdomain
                    printf '%s\n' "$dom" > /etc/xray/domain
                    printf '%s\n' "$dom" > /root/domain
                    printf 'IP=%s\n' "$dom" > /var/lib/kyt/ipvps.conf
                    printf '%s\n' "$ns_dom" > /root/nsdomain
                    printf '%s\n' "$ns_dom" > /etc/xray/dns
                    printf '%s\n' "$ns_dom" > /etc/slowdns/nsdomain
                    echo -e "Domain    : ${green}${dom}${NC}"
                    echo -e "NS Domain : ${green}${ns_dom}${NC}"
                    print_success "Install Subdomain Server"
                    break
                fi
            done
            break

        elif [[ "$dns" == "2" ]]; then
            apt install jq curl -y
            wget -q -O /root/cf "${REPO}files/cf" >/dev/null 2>&1
            chmod +x /root/cf
            bash /root/cf
            mkdir -p /etc/xray /etc/slowdns /var/lib/kyt
            auto_dom=$(tr -d '[:space:]' < /etc/xray/domain 2>/dev/null)
            [ -z "$auto_dom" ] && auto_dom=$(tr -d '[:space:]' < /root/domain 2>/dev/null)
            if [ -n "$auto_dom" ]; then
                printf '%s\n' "$auto_dom" > /etc/xray/domain
                printf '%s\n' "$auto_dom" > /root/domain
                printf '%s\n' "$auto_dom" > /etc/xray/scdomain
                printf 'IP=%s\n' "$auto_dom" > /var/lib/kyt/ipvps.conf
            fi
            ns_dom=$(tr -d '[:space:]' < /root/nsdomain 2>/dev/null)
            [ -z "$ns_dom" ] && ns_dom=$(tr -d '[:space:]' < /etc/xray/dns 2>/dev/null)
            if [ -z "$ns_dom" ] && [ -n "$auto_dom" ]; then
                ns_dom="ns.${auto_dom}"
            fi
            if [ -n "$ns_dom" ]; then
                printf '%s\n' "$ns_dom" > /root/nsdomain
                printf '%s\n' "$ns_dom" > /etc/xray/dns
                printf '%s\n' "$ns_dom" > /etc/slowdns/nsdomain
            fi
            print_success "Install Subdomain Server"
            break
        else
            echo "Input tidak valid, harap pilih 1 atau 2."
            continue 
        fi
    done
}

restart_system(){
clear
MYIP=$(curl -sS ipv4.icanhazip.com)
izinsc="https://raw.githubusercontent.com/Pujianto1219/autoscript/main/register"
rm -f /usr/bin/user
username=$(curl $izinsc | grep $MYIP | awk '{print $2}')
echo "$username" >/usr/bin/user
expx=$(curl $izinsc | grep $MYIP | awk '{print $3}')
echo "$expx" >/usr/bin/e

# DETAIL ORDER
username=$(cat /usr/bin/user 2>/dev/null || true)
oid=$(cat /usr/bin/ver 2>/dev/null || true)
exp=$(cat /usr/bin/e 2>/dev/null || true)
domain=$(tr -d '[:space:]' < /etc/xray/domain 2>/dev/null || true)

clear
DATE=$(date +'%Y-%m-%d')
CITY=$(curl -s ipinfo.io/city )
ISP=$(curl -s ipinfo.io/org | cut -d " " -f 2-10 )

Info="(${green}Online${NC})"
Error="(${RED}Expired${NC})"
today=$(date -d "0 days" +"%Y-%m-%d")
Exp1=$(curl -s "$izinsc" | grep -F "$MYIP" | awk '{print $4}')
if [[ -n "$Exp1" && "$today" < "$Exp1" ]]; then
sts="${Info}"
else
sts="${Error}"
fi
TIMES="10"
CHATID=""
KEY=""
if [[ -n "$CHATID" && -n "$KEY" ]]; then
URL="https://api.telegram.org/bot$KEY/sendMessage"
TIMEZONE=$(printf '%(%H:%M:%S)T')
TEXT="
<code>──────────────────────────</code>
<code>Install Special Autoscript V2.4</code>
<code>──────────────────────────</code>
<code>Username :</code> <code>$username</code>
<code>Domain   :</code> <code>$domain</code>
<code>IP       :</code> <code>$MYIP</code>
<code>ISP      :</code> <code>$ISP</code>
<code>Timezone :</code> <code>$TIMEZONE</code>
<code>Location :</code> <code>$CITY</code>
<code>Expired  :</code> <code>$exp</code>
<code>──────────────────────────</code>
<code>Created By Pujianto1219 $(date +%Y)</code>
<code>──────────────────────────</code>
"'&reply_markup={"inline_keyboard":[[{"text":"ORDER SCRIPT","url":"https://t.me/Pujianto1219"}]]}'

curl -s --max-time $TIMES -d "chat_id=$CHATID&disable_web_page_preview=1&text=$TEXT&parse_mode=html" "$URL" >/dev/null
fi
}

# PASANG SSL
function pasang_ssl() {
clear
print_install "Install SSL Subdomain Server"
mkdir -p /etc/xray /root/.acme.sh
domain=$(tr -d '[:space:]' < /etc/xray/domain 2>/dev/null)
[ -z "$domain" ] && domain=$(tr -d '[:space:]' < /root/domain 2>/dev/null)
STOPWEBSERVER=$(lsof -i:80 2>/dev/null | cut -d' ' -f1 | awk 'NR==2 {print $1}')
[ -n "$STOPWEBSERVER" ] && systemctl stop "$STOPWEBSERVER" >/dev/null 2>&1 || true
systemctl stop nginx haproxy apache2 >/dev/null 2>&1 || true
sleep 1

if [ ! -x /root/.acme.sh/acme.sh ]; then
    curl -fsSL "https://raw.githubusercontent.com/acmesh-official/acme.sh/master/acme.sh" -o /root/.acme.sh/acme.sh         || curl -fsSL "https://acme-install.netlify.app/acme.sh" -o /root/.acme.sh/acme.sh
    chmod 700 /root/.acme.sh/acme.sh
fi
/root/.acme.sh/acme.sh --upgrade --auto-upgrade >/dev/null 2>&1 || true
/root/.acme.sh/acme.sh --set-default-ca --server letsencrypt >/dev/null 2>&1 || true
/root/.acme.sh/acme.sh --issue -d "$domain" --standalone -k ec-256 --force
/root/.acme.sh/acme.sh --install-cert -d "$domain" --ecc     --fullchain-file /etc/xray/xray.crt     --key-file /etc/xray/xray.key     --reloadcmd "chmod 644 /etc/xray/xray.crt; chown root:www-data /etc/xray/xray.key 2>/dev/null || true; chmod 640 /etc/xray/xray.key; if [ -d /etc/haproxy ]; then (umask 077; cat /etc/xray/xray.crt /etc/xray/xray.key > /etc/haproxy/hap.pem); fi; systemctl restart nginx xray haproxy >/dev/null 2>&1 || true"
chmod 644 /etc/xray/xray.crt 2>/dev/null || true
chown root:www-data /etc/xray/xray.key 2>/dev/null || true
chmod 640 /etc/xray/xray.key 2>/dev/null || true
print_success "Install SSL Subdomain Server"
}

function make_folder_xray() {
rm -rf /etc/vmess/.vmess.db
rm -rf /etc/vless/.vless.db
rm -rf /etc/trojan/.trojan.db
rm -rf /etc/shadowsocks/.shadowsocks.db
rm -rf /etc/ssh/.ssh.db
rm -rf /etc/bot/.bot.db
rm -rf /etc/user-create/user.log
mkdir -p /etc/bot
mkdir -p /etc/xray
mkdir -p /etc/vmess
mkdir -p /etc/vless
mkdir -p /etc/trojan
mkdir -p /etc/shadowsocks
mkdir -p /etc/ssh
mkdir -p /usr/bin/xray/
mkdir -p /var/log/xray/
mkdir -p /var/www/html
mkdir -p /var/www/html/status
mkdir -p /etc/kyt/limit/vmess/ip
mkdir -p /etc/kyt/limit/vless/ip
mkdir -p /etc/kyt/limit/trojan/ip
mkdir -p /etc/kyt/limit/ssh/ip
mkdir -p /etc/kyt/limit/ssh/quota
mkdir -p /etc/limit/vmess
mkdir -p /etc/limit/vless
mkdir -p /etc/limit/trojan
mkdir -p /etc/limit/ssh
mkdir -p /etc/user-create
chmod +x /var/log/xray
touch /etc/xray/domain
touch /var/log/xray/access.log
touch /var/log/xray/error.log
touch /etc/vmess/.vmess.db
touch /etc/vless/.vless.db
touch /etc/trojan/.trojan.db
touch /etc/shadowsocks/.shadowsocks.db
touch /etc/ssh/.ssh.db
touch /etc/bot/.bot.db
echo "& plughin Account" >> /etc/vmess/.vmess.db
echo "& plughin Account" >> /etc/vless/.vless.db
echo "& plughin Account" >> /etc/trojan/.trojan.db
echo "& plughin Account" >> /etc/shadowsocks/.shadowsocks.db
echo "& plughin Account" >> /etc/ssh/.ssh.db
echo "Database Log Create User Account" >> /etc/user-create/user.log
}

function install_xray() {
    clear
    print_install "Install Xray"
    
    # 1. Setup Direktori Socket
    domainSock_dir="/run/xray"
    ! [ -d $domainSock_dir ] && mkdir -p $domainSock_dir
    chown www-data:www-data $domainSock_dir
    
    # 2. Install Xray Core (By-pass script installer resmi yang rewel & error opsi '@')
    wget -qO /tmp/xray.zip "https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip"
    unzip -q /tmp/xray.zip xray -d /usr/local/bin/
    chmod +x /usr/local/bin/xray
    rm -f /tmp/xray.zip
    
    # 3. Download & Cuci Config JSON (Sangat Krusial)
    wget -O /etc/xray/config.json "${REPO}config/config.json" >/dev/null 2>&1
    dos2unix /etc/xray/config.json >/dev/null 2>&1
    
    # 4. Download Service Tambahan
    wget -O /etc/systemd/system/runn.service "${REPO}files/runn.service" >/dev/null 2>&1
    dos2unix /etc/systemd/system/runn.service >/dev/null 2>&1
    chmod 644 /etc/systemd/system/runn.service
    
    print_success "Install Xray"
    clear
    
    # ==============================================================
    
    print_install "Install Package Configuration"
    domain=$(cat /etc/xray/domain)
    curl -s ipinfo.io/city > /etc/xray/city
    curl -s ipinfo.io/org | cut -d " " -f 2-10 > /etc/xray/isp
    
    # 5. Konfigurasi HAProxy (Dicari & Dicuci)
    wget -O /etc/haproxy/haproxy.cfg "${REPO}config/haproxy.cfg" > /dev/null 2>&1
    dos2unix /etc/haproxy/haproxy.cfg >/dev/null 2>&1
    sed -i -e '$a\' /etc/haproxy/haproxy.cfg >/dev/null 2>&1
    sed -i "s/xxx/${domain}/g" /etc/haproxy/haproxy.cfg
    
    # 6. Konfigurasi Nginx (Diunduh & Dicuci)
    wget -O /etc/nginx/conf.d/xray.conf "${REPO}config/xray.conf" > /dev/null 2>&1
    dos2unix /etc/nginx/conf.d/xray.conf >/dev/null 2>&1
    sed -i "s/xxx/${domain}/g" /etc/nginx/conf.d/xray.conf
    # Izinkan akses halaman akun HTML/TXT & status JSON langsung lewat domain (port 443 via 1010 & 1013)
    python3 - << 'PY_XRAY_CONF' >/dev/null 2>&1 || true
p = "/etc/nginx/conf.d/xray.conf"
with open(p, "r", encoding="utf-8") as f:
    c = f.read()
if "ssh|trojan|vless|vmess" not in c:
    loc = (
        '    location ~ ^/(ssh|trojan|vless|vmess)-[A-Za-z0-9._-]+\\.(html|txt)$ {\n'
        '        root /var/www/html;\n'
        '        add_header Cache-Control "no-cache";\n'
        '    }\n'
        '    location ~ ^/status/(ssh|trojan|vless|vmess)-[A-Za-z0-9._-]+\\.json$ {\n'
        '        root /var/www/html;\n'
        '        add_header Cache-Control "no-store";\n'
        '    }\n'
    )
    for anchor in ("    location ~ /vless {", "    location ~ /vless-grpc {"):
        if anchor in c:
            c = c.replace(anchor, loc + anchor, 1)
    with open(p, "w", encoding="utf-8") as f:
        f.write(c)
PY_XRAY_CONF
    
    rm -f /etc/nginx/sites-enabled/default /etc/nginx/conf.d/default.conf
    if curl -fsSL "${REPO}config/nginx.conf" -o /tmp/nginx.conf.new && [ -s /tmp/nginx.conf.new ]; then
        dos2unix /tmp/nginx.conf.new >/dev/null 2>&1 || true
        mv -f /tmp/nginx.conf.new /etc/nginx/nginx.conf
    else
        rm -f /tmp/nginx.conf.new
    fi
    nginx -t >/dev/null 2>&1 || true
    
    # 7. Setup SSL & PEM untuk HAProxy
    if [ -s /etc/xray/xray.crt ] && [ -s /etc/xray/xray.key ]; then
        (umask 077; cat /etc/xray/xray.crt /etc/xray/xray.key > /etc/haproxy/hap.pem)
        if getent group haproxy >/dev/null 2>&1; then
            chown root:haproxy /etc/haproxy/hap.pem
            chmod 640 /etc/haproxy/hap.pem
        else
            chmod 600 /etc/haproxy/hap.pem
        fi
    fi
    
    # 8. Hapus sisa service lama dan buat yang baru
    rm -rf /etc/systemd/system/xray.service.d
    
cat > /etc/systemd/system/xray.service << EOF
[Unit]
Description=Xray Service
Documentation=https://t.me/Pujianto1219
After=network.target nss-lookup.target

[Service]
User=www-data
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/usr/local/bin/xray run -config /etc/xray/config.json
Restart=on-failure
RestartPreventExitStatus=23
LimitNPROC=10000
LimitNOFILE=1000000

[Install]
WantedBy=multi-user.target
EOF

    # ================== PERBAIKAN KRUSIAL ==================
    # Download GeoIP & Geosite agar Xray tidak crash
    wget -q -O /usr/local/bin/geosite.dat "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geosite.dat" >/dev/null 2>&1
    wget -q -O /usr/local/bin/geoip.dat "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/latest/download/geoip.dat" >/dev/null 2>&1

    # Setup Folder & Hak Akses Log agar Xray (www-data) tidak ditolak
    mkdir -p /var/log/xray/
    chown -R www-data:www-data /var/log/xray/
    chmod -R 755 /var/log/xray/
    # =======================================================

    # 9. Terapkan konfigurasi SystemD & Jalankan Xray
    systemctl daemon-reload
    systemctl enable xray
    systemctl restart xray
    
    print_success "Install Package Configuration"
}
function ssh(){
clear
print_install "Install Password SSH"
if wget -q -O /tmp/common-password.new "${REPO}files/password" && [ -s /tmp/common-password.new ]; then
dos2unix /tmp/common-password.new >/dev/null 2>&1
mv -f /tmp/common-password.new /etc/pam.d/common-password
chmod 644 /etc/pam.d/common-password
else
rm -f /tmp/common-password.new
fi
DEBIAN_FRONTEND=noninteractive dpkg-reconfigure keyboard-configuration
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/altgr select The default for the keyboard layout"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/compose select No compose key"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/ctrl_alt_bksp boolean false"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/layoutcode string de"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/layout select English"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/modelcode string pc105"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/model select Generic 105-key (Intl) PC"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/optionscode string"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/store_defaults_in_debconf_db boolean true"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/switch select No temporary switch"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/toggle select No toggling"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/unsupported_config_layout boolean true"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/unsupported_config_options boolean true"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/unsupported_layout boolean true"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/unsupported_options boolean true"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/variantcode string"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/variant select English"
debconf-set-selections <<<"keyboard-configuration keyboard-configuration/xkb-keymap select"

cd
cat > /etc/systemd/system/rc-local.service <<-END
[Unit]
Description=/etc/rc.local
ConditionPathExists=/etc/rc.local

[Service]
Type=forking
ExecStart=/etc/rc.local start
TimeoutSec=0
StandardOutput=tty
RemainAfterExit=yes
SysVStartPriority=99

[Install]
WantedBy=multi-user.target
END

cat > /etc/rc.local <<-END
#!/bin/sh -e
# rc.local
# By default this script does nothing.
exit 0
END

chmod +x /etc/rc.local
systemctl enable rc-local
systemctl start rc-local.service

echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6
sed -i '$ i\echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6' /etc/rc.local
ln -fs /usr/share/zoneinfo/Asia/Jakarta /etc/localtime
sed -i 's/AcceptEnv/#AcceptEnv/g' /etc/ssh/sshd_config
print_success "Install Password SSH"
}

function udp_mini(){
clear
print_install "Install Service Limit IP & Quota"
wget -q -O /root/fv-tunnel ${REPO}config/fv-tunnel
chmod +x /root/fv-tunnel
bash /root/fv-tunnel

clear
# INSTALL PORT UDP MINI 7100,7200,7300
mkdir -p /usr/local/kyt/
wget -q -O /usr/local/kyt/udp-mini "${REPO}files/udp-mini"
chmod +x /usr/local/kyt/udp-mini
wget -q -O /etc/systemd/system/udp-mini-1.service "${REPO}files/udp-mini-1.service"
wget -q -O /etc/systemd/system/udp-mini-2.service "${REPO}files/udp-mini-2.service"
wget -q -O /etc/systemd/system/udp-mini-3.service "${REPO}files/udp-mini-3.service"
systemctl disable udp-mini-1
systemctl stop udp-mini-1
systemctl enable udp-mini-1
systemctl start udp-mini-1
systemctl disable udp-mini-2
systemctl stop udp-mini-2
systemctl enable udp-mini-2
systemctl start udp-mini-2
systemctl disable udp-mini-3
systemctl stop udp-mini-3
systemctl enable udp-mini-3
systemctl start udp-mini-3
print_success "Install Service Limit IP & Quota" 
}

function ins_SSHD(){
clear
print_install "Install SSHD"
if wget -q -O /tmp/sshd_config.new "${REPO}files/sshd" >/dev/null 2>&1 && [ -s /tmp/sshd_config.new ]; then
    dos2unix /tmp/sshd_config.new >/dev/null 2>&1
    if sshd -t -f /tmp/sshd_config.new >/dev/null 2>&1; then
        cp -f /etc/ssh/sshd_config /etc/ssh/sshd_config.bak 2>/dev/null || true
        mv -f /tmp/sshd_config.new /etc/ssh/sshd_config
        chmod 600 /etc/ssh/sshd_config
    else
        rm -f /tmp/sshd_config.new
    fi
else
    rm -f /tmp/sshd_config.new
fi
systemctl restart ssh >/dev/null 2>&1 || /etc/init.d/ssh restart
systemctl status ssh --no-pager >/dev/null 2>&1 || /etc/init.d/ssh status
print_success "Install SSHD" 
}

function ins_dropbear(){
    clear
    print_install "Install Dropbear"
    
    # 1. Install Dropbear bawaan OS
    apt-get install dropbear -y >/dev/null 2>&1
    
    # 2. HENTIKAN layanan sebelum menimpa file inti agar tidak bentrok/error
    /etc/init.d/dropbear stop >/dev/null 2>&1
    
    # 3. Unduh & Cuci file Konfigurasi (Teks)
    wget -q -O /etc/default/dropbear "${REPO}config/dropbear.conf"
    dos2unix /etc/default/dropbear >/dev/null 2>&1
    chmod 644 /etc/default/dropbear
    
    # 4. Unduh & Timpa file Binary Custom (JANGAN di-dos2unix!)
    if wget -q -O /tmp/dropbear.new "${REPO}files/dropbear" && [ -s /tmp/dropbear.new ] && head -c 4 /tmp/dropbear.new 2>/dev/null | grep -q $'\x7fELF'; then
        mv -f /tmp/dropbear.new /usr/sbin/dropbear
        chmod 0755 /usr/sbin/dropbear
    else
        rm -f /tmp/dropbear.new
    fi
    
    # 5. Nyalakan ulang layanan Dropbear
    systemctl daemon-reload
    /etc/init.d/dropbear start >/dev/null 2>&1
    /etc/init.d/dropbear restart >/dev/null 2>&1
    
    print_success "Install Dropbear" 
}

function ins_vnstat(){
clear
print_install "Install Vnstat"
NET=$(ip -o -4 route show to default | awk '{print $5}' | head -n 1)
apt -y install vnstat > /dev/null 2>&1
/etc/init.d/vnstat restart
apt -y install libsqlite3-dev > /dev/null 2>&1
wget -q ${REPO}files/vnstat-2.6.tar.gz
tar zxvf vnstat-2.6.tar.gz
cd vnstat-2.6
./configure --prefix=/usr --sysconfdir=/etc && make && make install
cd
vnstat -u -i $NET
sed -i 's/Interface "'""eth0""'"/Interface "'""$NET""'"/g' /etc/vnstat.conf
chown vnstat:vnstat /var/lib/vnstat -R
systemctl enable vnstat
/etc/init.d/vnstat restart
/etc/init.d/vnstat status
rm -f /root/vnstat-2.6.tar.gz
rm -rf /root/vnstat-2.6
print_success "Install Vnstat"
}

function ins_openvpn(){
clear
print_install "Install OpenVPN"
wget -q ${REPO}files/openvpn &&  chmod +x openvpn && ./openvpn
/etc/init.d/openvpn restart
print_success "Install OpenVPN" 
}

function ins_backup(){
clear
print_install "Install Backup Server"
apt install rclone -y
printf "q\n" | rclone config
wget -O /root/.config/rclone/rclone.conf "${REPO}config/rclone.conf"
cd /bin
git clone  https://github.com/magnific0/wondershaper.git
cd wondershaper
sudo make install
cd
rm -rf wondershaper
rm -rf /usr/local/sbin/wondershaper
echo > /home/limit
apt install msmtp-mta ca-certificates bsd-mailx -y
cat > /etc/msmtprc << EOF
defaults
tls on
tls_starttls on
tls_trust_file /etc/ssl/certs/ca-certificates.crt
account default
host smtp.gmail.com
port 587
auth on
user teohazzam@gmail.com
from teohazzam@gmail.com
password ikoo rxjw dnzc mhxg
logfile ~/.msmtp.log
EOF
chown www-data:www-data /etc/msmtprc
chmod 600 /etc/msmtprc
wget -q -O /etc/ipserver "${REPO}files/ipserver"
chmod +x /etc/ipserver
bash /etc/ipserver
print_success "Install Backup Server" 
}

clear
function ins_swab(){
clear
print_install "Install Swap 2 G"
gotop_latest="$(curl -s https://api.github.com/repos/xxxserxxx/gotop/releases | grep tag_name | sed -E 's/.*"v(.*)".*/\1/' | head -n 1)"
gotop_link="https://github.com/xxxserxxx/gotop/releases/download/v$gotop_latest/gotop_v"$gotop_latest"_linux_amd64.deb"
curl -sL "$gotop_link" -o /tmp/gotop.deb
dpkg -i /tmp/gotop.deb > /dev/null 2>&1

if [ ! -f /swapfile ]; then
dd if=/dev/zero of=/swapfile bs=1024 count=2097152
mkswap /swapfile
chown root:root /swapfile
chmod 0600 /swapfile
swapon /swapfile
fi
grep -q '^/swapfile ' /etc/fstab || echo '/swapfile swap swap defaults 0 0' >> /etc/fstab

chronyd -q 'server 0.id.pool.ntp.org iburst'
chronyc sourcestats -v
chronyc tracking -v

wget -q ${REPO}files/bbr.sh &&  chmod +x bbr.sh && ./bbr.sh
grep -q "^Banner /etc/kyt.txt" /etc/ssh/sshd_config || echo "Banner /etc/kyt.txt" >> /etc/ssh/sshd_config
sed -i 's@DROPBEAR_BANNER=""@DROPBEAR_BANNER="/etc/kyt.txt"@g' /etc/default/dropbear
wget -O /etc/kyt.txt "${REPO}files/issue.net"
print_success "Install Swap 2 G" 
}

function ins_epro(){
    clear
    print_install "Install ePro WebSocket Proxy"
    
    # 1. Unduh Binary ePro (Jangan di-dos2unix)
    wget -O /usr/bin/ws "${REPO}files/ws" >/dev/null 2>&1
    chmod +x /usr/bin/ws
    
    # 2. Unduh & Cuci Konfigurasi Teks
    wget -O /usr/bin/tun.conf "${REPO}config/tun.conf" >/dev/null 2>&1
    dos2unix /usr/bin/tun.conf >/dev/null 2>&1
    chmod 644 /usr/bin/tun.conf
    
    # 3. Unduh & Cuci File Service SystemD
    wget -O /etc/systemd/system/ws.service "${REPO}files/ws.service" >/dev/null 2>&1
    dos2unix /etc/systemd/system/ws.service >/dev/null 2>&1
    chmod 644 /etc/systemd/system/ws.service
    
    # 4. Terapkan & Nyalakan Layanan
    systemctl daemon-reload
    systemctl enable ws
    systemctl restart ws
    
    # 5. Instalasi FTVPN
    wget -O /usr/sbin/ftvpn "${REPO}files/ftvpn" >/dev/null 2>&1
    chmod +x /usr/sbin/ftvpn
    
    # 6. Simpan Aturan Firewall (Iptables)
    iptables-save > /etc/iptables.up.rules
    iptables-restore -t < /etc/iptables.up.rules
    netfilter-persistent save > /dev/null 2>&1
    netfilter-persistent reload > /dev/null 2>&1

    cd
    apt autoclean -y > /dev/null 2>&1
    apt autoremove -y > /dev/null 2>&1
    print_success "Install ePro WebSocket Proxy" 
}

ins_udp() {
clear
print_install "Install UDP-Custom"
cd
mkdir -p /root/udp

# change to time GMT+7
echo "change to time GMT+7"
ln -fs /usr/share/zoneinfo/Asia/Jakarta /etc/localtime

# install udp-custom
echo downloading udp-custom
curl -fsSL "https://drive.usercontent.google.com/download?id=1ixz82G_ruRBnEEp4vLPNF2KZ1k8UfrkV&export=download&confirm=t" -o /root/udp/udp-custom || \
wget -q --show-progress --load-cookies /tmp/cookies.txt "https://docs.google.com/uc?export=download&confirm=$(wget --quiet --save-cookies /tmp/cookies.txt --keep-session-cookies --no-check-certificate 'https://docs.google.com/uc?export=download&id=1ixz82G_ruRBnEEp4vLPNF2KZ1k8UfrkV' -O- | sed -rn 's/.*confirm=([0-9A-Za-z_]+).*/\1\n/p')&id=1ixz82G_ruRBnEEp4vLPNF2KZ1k8UfrkV" -O /root/udp/udp-custom
rm -rf /tmp/cookies.txt
chmod +x /root/udp/udp-custom 2>/dev/null || true

echo downloading default config
curl -fsSL "https://drive.usercontent.google.com/download?id=1klXTiKGUd2Cs5cBnH3eK2Q1w50Yx3jbf&export=download&confirm=t" -o /root/udp/config.json || \
wget -q --show-progress --load-cookies /tmp/cookies.txt "https://docs.google.com/uc?export=download&confirm=$(wget --quiet --save-cookies /tmp/cookies.txt --keep-session-cookies --no-check-certificate 'https://docs.google.com/uc?export=download&id=1klXTiKGUd2Cs5cBnH3eK2Q1w50Yx3jbf' -O- | sed -rn 's/.*confirm=([0-9A-Za-z_]+).*/\1\n/p')&id=1klXTiKGUd2Cs5cBnH3eK2Q1w50Yx3jbf" -O /root/udp/config.json
rm -rf /tmp/cookies.txt
chmod 644 /root/udp/config.json 2>/dev/null || true

UDP_EXCLUDE="${1:-53,5300,5301,7100,7200,7300}"
cat > /etc/systemd/system/udp-custom.service << EOF
[Unit]
Description=UDP Custom by Pujianto1219

[Service]
User=root
Type=simple
ExecStart=/root/udp/udp-custom server -exclude ${UDP_EXCLUDE}
WorkingDirectory=/root/udp/
Restart=always
RestartSec=2s

[Install]
WantedBy=default.target
EOF

echo start service udp-custom
systemctl start udp-custom &>/dev/null

echo enable service udp-custom
systemctl enable udp-custom &>/dev/null
print_success "Install UDP-Custom"
}

function ins_restart(){
clear
print_install "Restarting All Service"
/etc/init.d/nginx restart
/etc/init.d/openvpn restart
/etc/init.d/ssh restart
/etc/init.d/dropbear restart
/etc/init.d/vnstat restart
systemctl restart haproxy
/etc/init.d/cron restart
systemctl daemon-reload
systemctl start netfilter-persistent
systemctl enable --now nginx
systemctl enable --now xray
systemctl enable --now rc-local >/dev/null 2>&1
systemctl enable --now dropbear
systemctl enable --now openvpn
systemctl enable --now cron
systemctl enable --now haproxy
systemctl enable --now netfilter-persistent
systemctl enable --now ws
systemctl enable --now udp-custom
history -c
echo "unset HISTFILE" >> /etc/profile

cd
rm -f /root/openvpn
rm -f /root/key.pem
rm -f /root/cert.pem
print_success "Restarting All Service"
}

# INSTALL MENU
function menu(){
clear
print_install "Install Menu Packages"
rm -rf /tmp/menu_pkg menu menu.zip
mkdir -p /tmp/menu_pkg/extract

wget -qO /tmp/menu_pkg/menu.zip "${REPO}menu/menu.zip"
if ! unzip -oq /tmp/menu_pkg/menu.zip -d /tmp/menu_pkg/extract; then
    echo -e "[ ERROR ] Gagal mengekstrak menu.zip!"
    rm -rf /tmp/menu_pkg
    return 1
fi

# Hapus BOM & CRLF (Windows/HP) khusus file teks/script (aman untuk binary, tidak butuh dos2unix)
find /tmp/menu_pkg/extract -type f -exec grep -Iq . {} \; -exec sed -i '1s/^\xef\xbb\xbf//; s/\r$//' {} +
find /tmp/menu_pkg/extract -type f -exec chmod +x {} +

# Pindahkan ke /usr/local/sbin (otomatis cocok baik isi zip di dalam folder menu/ maupun langsung file)
if [ -d /tmp/menu_pkg/extract/menu ]; then
    mv -f /tmp/menu_pkg/extract/menu/* /usr/local/sbin/
else
    mv -f /tmp/menu_pkg/extract/* /usr/local/sbin/
fi

# Auto-patch error redirection pada script member*, cek*, & daemon sshquota
for f in /usr/local/sbin/{member,cek}{ssh,vmess,vless,trojan} /usr/bin/sshquota; do
    [ -f "$f" ] || continue
    sed -i 's/\r$//' "$f"
    sed -i -E 's#tr -d '\''\[:space:\]'\'' < "([^"]+)" 2>/dev/null#[ -r "\1" ] \&\& tr -d '\''[:space:]'\'' < "\1" || true#g' "$f"
    chmod +x "$f"
done
systemctl is-active --quiet limitssh && systemctl restart limitssh >/dev/null 2>&1 || true

# Pengaman akhir agar seluruh script teks di /usr/local/sbin selalu bersih & executable
find /usr/local/sbin -maxdepth 1 -type f -exec grep -Iq . {} \; -exec sed -i '1s/^\xef\xbb\xbf//; s/\r$//' {} +
chmod +x /usr/local/sbin/* >/dev/null 2>&1
rm -rf /tmp/menu_pkg
}

# MENU MENJADI DEFAULT
function profile(){
clear
cat > /root/.profile << 'EOF'
# ~/.profile: executed by Bourne-compatible login shells.
if [ "$BASH" ]; then
    if [ -f ~/.bashrc ]; then
        . ~/.bashrc
    fi
fi
mesg n || true
welcome
EOF

chmod 644 /root/.profile
cat > /etc/cron.d/xp <<-END
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
30 23 * * * root /usr/local/sbin/xp
END

cat > /etc/cron.d/dailyreboot <<-END
SHELL=/bin/sh
PATH=/usr/local/sbin:/usr/local/bin:/sbin:/bin:/usr/sbin:/usr/bin
0 3 * * * root reboot
END

echo "*/1 * * * * root echo -n > /var/log/nginx/access.log" > /etc/cron.d/log.nginx
echo "0 */6 * * * root truncate -s 0 /var/log/xray/access.log" > /etc/cron.d/log.xray
systemctl restart cron

cat > /etc/systemd/system/rc-local.service << EOF
[Unit]
Description=/etc/rc.local
ConditionPathExists=/etc/rc.local
[Service]
Type=forking
ExecStart=/etc/rc.local start
TimeoutSec=0
StandardOutput=tty
RemainAfterExit=yes
SysVStartPriority=99
[Install]
WantedBy=multi-user.target
EOF

grep -qxF "/bin/false" /etc/shells || echo "/bin/false" >> /etc/shells
grep -qxF "/usr/sbin/nologin" /etc/shells || echo "/usr/sbin/nologin" >> /etc/shells
cat > /etc/rc.local << EOF
#!/bin/sh -e
# rc.local
echo 1 > /proc/sys/net/ipv6/conf/all/disable_ipv6
iptables -C INPUT -p udp --dport 5300 -j ACCEPT 2>/dev/null || iptables -I INPUT -p udp --dport 5300 -j ACCEPT
iptables -C INPUT -p udp --dport 5301 -j ACCEPT 2>/dev/null || iptables -I INPUT -p udp --dport 5301 -j ACCEPT
iptables -t nat -C PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300 2>/dev/null || iptables -t nat -I PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300
exit 0
EOF

chmod +x /etc/rc.local
print_success "Install Menu Packages"
}

# INSTALL SLOWDNS (DNSTT) FOR SSH & V2RAY/XRAY
function ins_slowdns(){
clear
print_install "Install SlowDNS (SSH & V2Ray)"
mkdir -p /etc/slowdns
local base_dom NS_DOMAIN
base_dom=$(tr -d '[:space:]' < /etc/xray/domain 2>/dev/null || tr -d '[:space:]' < /root/domain 2>/dev/null)
NS_DOMAIN=$(tr -d '[:space:]' < /etc/slowdns/nsdomain 2>/dev/null || tr -d '[:space:]' < /etc/xray/dns 2>/dev/null || tr -d '[:space:]' < /root/nsdomain 2>/dev/null)
if [ -z "$NS_DOMAIN" ] && [ -n "$base_dom" ]; then
    NS_DOMAIN="ns.${base_dom}"
fi
if [ -z "$NS_DOMAIN" ]; then
    read -rp "Masukkan NS Domain SlowDNS (contoh: ns.domain.com) : " NS_DOMAIN
    NS_DOMAIN=$(printf '%s' "$NS_DOMAIN" | tr -d '[:space:]')
fi
printf '%s\n' "$NS_DOMAIN" > /etc/slowdns/nsdomain
printf '%s\n' "$NS_DOMAIN" > /etc/xray/dns
printf '%s\n' "$NS_DOMAIN" > /root/nsdomain

# Unduh binary dnstt-server dari repo; jika tidak tersedia, compile dari sumber resmi Bamsoftware
rm -f /etc/slowdns/dnstt-server
wget -q -O /etc/slowdns/dnstt-server "${REPO}files/dnstt-server" >/dev/null 2>&1 || true
if [ ! -s /etc/slowdns/dnstt-server ] || ! head -c 4 /etc/slowdns/dnstt-server 2>/dev/null | grep -q $'\x7fELF'; then
    rm -f /etc/slowdns/dnstt-server
    if ! command -v go >/dev/null 2>&1; then
        DEBIAN_FRONTEND=noninteractive apt-get install -y golang-go >/dev/null 2>&1
    fi
    rm -rf /tmp/dnstt_build /tmp/go_tc
    # Cara 1 (tercepat & paling stabil): go install langsung dari proxy.golang.org
    GOBIN=/etc/slowdns GOTOOLCHAIN=auto GOPROXY=https://proxy.golang.org,direct         go install www.bamsoftware.com/git/dnstt.git/dnstt-server@latest || true

    # Cara 2 (fallback jika Go bawaan OS < 1.21): unduh toolchain Go terbaru lalu go install
    if [ ! -s /etc/slowdns/dnstt-server ]; then
        GO_VER=$(curl -fsSL "https://go.dev/VERSION?m=text" 2>/dev/null | head -n 1 | tr -d '[:space:]')
        if [ -n "$GO_VER" ] && curl -fsSL "https://go.dev/dl/${GO_VER}.linux-amd64.tar.gz" -o /tmp/go_tc.tgz 2>/dev/null; then
            mkdir -p /tmp/go_tc
            tar -C /tmp/go_tc -xzf /tmp/go_tc.tgz >/dev/null 2>&1 || true
            PATH="/tmp/go_tc/go/bin:${PATH}" GOBIN=/etc/slowdns GOTOOLCHAIN=auto GOPROXY=https://proxy.golang.org,direct                 /tmp/go_tc/go/bin/go install www.bamsoftware.com/git/dnstt.git/dnstt-server@latest || true
        fi
        rm -rf /tmp/go_tc /tmp/go_tc.tgz
    fi

    # Cara 3 (fallback git clone penuh tanpa --depth 1, karena bamsoftware memakai dumb HTTP)
    if [ ! -s /etc/slowdns/dnstt-server ]; then
        if git clone https://www.bamsoftware.com/git/dnstt.git /tmp/dnstt_build; then
            (cd /tmp/dnstt_build/dnstt-server && GOTOOLCHAIN=auto go build -o /etc/slowdns/dnstt-server .) || true
        fi
        rm -rf /tmp/dnstt_build
    fi
fi

if [ ! -s /etc/slowdns/dnstt-server ]; then
    print_error "Gagal memasang binary dnstt-server"
    return 1
fi
chmod 0755 /etc/slowdns/dnstt-server

# Generate pasangan key Noise jika belum ada
if [ ! -s /etc/slowdns/server.key ] || [ ! -s /etc/slowdns/server.pub ]; then
    /etc/slowdns/dnstt-server -gen-key \
        -privkey-file /etc/slowdns/server.key \
        -pubkey-file /etc/slowdns/server.pub >/dev/null 2>&1
fi
chmod 600 /etc/slowdns/server.key
chmod 644 /etc/slowdns/server.pub

# Service SlowDNS SSH (UDP 5300 <- redirect UDP 53 -> Dropbear 127.0.0.1:109)
cat > /etc/systemd/system/server-sldns.service << EOF
[Unit]
Description=SlowDNS Server (SSH)
After=network.target dropbear.service

[Service]
Type=simple
User=root
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/etc/slowdns/dnstt-server -udp :5300 -privkey-file /etc/slowdns/server.key ${NS_DOMAIN} 127.0.0.1:109
MemoryMax=128M
CPUQuota=50%
Restart=on-failure
RestartSec=3s

[Install]
WantedBy=multi-user.target
EOF

# Service SlowDNS V2Ray/Xray (UDP 5301 -> Nginx/Xray WS 127.0.0.1:80)
cat > /etc/systemd/system/server-sldns-v2ray.service << EOF
[Unit]
Description=SlowDNS Server (V2Ray/Xray)
After=network.target

[Service]
Type=simple
User=root
CapabilityBoundingSet=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
AmbientCapabilities=CAP_NET_ADMIN CAP_NET_BIND_SERVICE
NoNewPrivileges=true
ExecStart=/etc/slowdns/dnstt-server -udp :5301 -privkey-file /etc/slowdns/server.key ${NS_DOMAIN} 127.0.0.1:80
MemoryMax=128M
CPUQuota=50%
Restart=on-failure
RestartSec=3s

[Install]
WantedBy=multi-user.target
EOF

# Helper ringan untuk mengganti target port 53 (SSH 5300 / V2Ray 5301) & cek status SlowDNS
cat > /usr/local/sbin/sldns-mode << 'SLDNS_EOF'
#!/bin/bash
set -euo pipefail
MODE="${1:-status}"
NS_DOM=$(cat /etc/slowdns/nsdomain 2>/dev/null || echo "-")
PUB_KEY=$(cat /etc/slowdns/server.pub 2>/dev/null || echo "-")

switch_port53() {
    local target="$1"
    iptables -t nat -D PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300 2>/dev/null || true
    iptables -t nat -D PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5301 2>/dev/null || true
    iptables -t nat -I PREROUTING -p udp --dport 53 -j REDIRECT --to-ports "$target"
    if [ -f /etc/rc.local ]; then
        sed -i -E "s/--to-ports (5300|5301)/--to-ports ${target}/g" /etc/rc.local
    fi
    netfilter-persistent save >/dev/null 2>&1 || true
    echo "OK: UDP port 53 sekarang diarahkan ke port ${target} (${MODE})."
}

case "$MODE" in
    ssh)    switch_port53 5300 ;;
    v2ray)  switch_port53 5301 ;;
    status)
        echo "NS Domain : ${NS_DOM}"
        echo "Public Key: ${PUB_KEY}"
        echo "SSH  (5300): $(systemctl is-active server-sldns 2>/dev/null || echo inactive)"
        echo "V2Ray(5301): $(systemctl is-active server-sldns-v2ray 2>/dev/null || echo inactive)"
        echo "NAT Port 53:"
        iptables -t nat -S PREROUTING 2>/dev/null | grep -E -- '--dport 53\b' || echo "  (belum ada rule)"
        ;;
    *)
        echo "Gunakan: sldns-mode [ssh|v2ray|status]"
        exit 1
        ;;
esac
SLDNS_EOF
chmod 0755 /usr/local/sbin/sldns-mode

# Buka port 5300 (SSH) & 5301 (V2Ray) serta arahkan UDP 53 -> 5300 secara default
iptables -C INPUT -p udp --dport 5300 -j ACCEPT 2>/dev/null || iptables -I INPUT -p udp --dport 5300 -j ACCEPT
iptables -C INPUT -p udp --dport 5301 -j ACCEPT 2>/dev/null || iptables -I INPUT -p udp --dport 5301 -j ACCEPT
iptables -t nat -D PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300 2>/dev/null || true
iptables -t nat -D PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5301 2>/dev/null || true
iptables -t nat -I PREROUTING -p udp --dport 53 -j REDIRECT --to-ports 5300
netfilter-persistent save >/dev/null 2>&1 || true

systemctl daemon-reload
systemctl enable --now server-sldns >/dev/null 2>&1 || true
systemctl enable --now server-sldns-v2ray >/dev/null 2>&1 || true
print_success "Install SlowDNS (SSH & V2Ray)"
}

# INSTALL REAL-TIME ACCOUNT STATUS COLLECTOR
function ins_realtime_status(){
clear
print_install "Install Real-Time Account Status"
mkdir -p /var/www/html/status /var/lock
chmod 755 /var/www/html/status

cat > /usr/local/sbin/account-stats-updater << 'ACCOUNT_STATS_EOF'
#!/bin/bash
# Lightweight real-time account status collector (static JSON snapshots for Nginx port 81)
# Runs once per interval via systemd timer/cron — zero per-request server load.

export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin:${PATH}"
shopt -s assoc_expand_once 2>/dev/null || true
shopt -s nullglob

WWW_DIR="${WWW_DIR:-/var/www/html}"
STATUS_DIR="${STATUS_DIR:-${WWW_DIR}/status}"
LOCK_FILE="${LOCK_FILE:-/var/lock/account-stats-updater.lock}"
ACTIVE_WINDOW="${ACTIVE_WINDOW:-180}"

mkdir -p "$STATUS_DIR" /var/lock

# Singleton lock agar tidak pernah bertumpuk
exec 9>"$LOCK_FILE"
flock -n 9 || exit 0

is_valid_user() {
    local u="$1"
    [[ -n "$u" && "$u" != "." && "$u" != ".." && "$u" != "root" && "$u" != "UNDEF" && "$u" =~ ^[A-Za-z0-9._-]+$ ]]
}

read_num_file() {
    local f="$1"
    [ -f "$f" ] && [ -r "$f" ] || { printf '0'; return 0; }
    local v
    v=$(head -c 64 "$f" 2>/dev/null | tr -d '[:space:]')
    if [[ "$v" =~ ^[0-9]+$ ]]; then
        printf '%s' "$v"
    else
        printf '0'
    fi
}

# 1. Inventarisasi akun yang memiliki file .html di /var/www/html
declare -A TRACK_SSH TRACK_TROJAN TRACK_VLESS TRACK_VMESS TRACK_KEYS
for f in "${WWW_DIR}"/ssh-*.html "${WWW_DIR}"/trojan-*.html "${WWW_DIR}"/vless-*.html "${WWW_DIR}"/vmess-*.html; do
    base="${f##*/}"
    key="${base%.html}"
    proto="${key%%-*}"
    user="${key#*-}"
    is_valid_user "$user" || continue
    TRACK_KEYS["$key"]=1
    case "$proto" in
        ssh)    TRACK_SSH["$user"]=1 ;;
        trojan) TRACK_TROJAN["$user"]=1 ;;
        vless)  TRACK_VLESS["$user"]=1 ;;
        vmess)  TRACK_VMESS["$user"]=1 ;;
    esac
done

# Bersihkan .json yatim yang .html-nya sudah dihapus
for jf in "${STATUS_DIR}"/*.json; do
    jbase="${jf##*/}"
    jkey="${jbase%.json}"
    if [ -z "${TRACK_KEYS["$jkey"]:-}" ]; then
        rm -f "$jf"
    fi
done

(( ${#TRACK_KEYS[@]} == 0 )) && exit 0

NOW_TS=$(date +%s)

# 2. Kumpulkan sesi aktif Xray (Trojan, VLESS, VMess) dalam 1 pass ringan
declare -A XRAY_IP_COUNT XRAY_LAST_LOGIN
if (( ${#TRACK_TROJAN[@]} + ${#TRACK_VLESS[@]} + ${#TRACK_VMESS[@]} > 0 )) && [ -f "/var/log/xray/access.log" ] && [ -r "/var/log/xray/access.log" ]; then
    cutoff=$(date -d "${ACTIVE_WINDOW} seconds ago" +"%Y/%m/%d %H:%M:%S" 2>/dev/null || true)
    while IFS='|' read -r u cnt last_t; do
        is_valid_user "$u" || continue
        [[ "$cnt" =~ ^[0-9]+$ ]] || continue
        XRAY_IP_COUNT["$u"]="$((10#$cnt))"
        XRAY_LAST_LOGIN["$u"]="$last_t"
    done < <({
        if command -v timeout >/dev/null 2>&1; then
            timeout 5s tail -n 3000 /var/log/xray/access.log
        else
            tail -n 3000 /var/log/xray/access.log
        fi
    } 2>/dev/null | LC_ALL=C awk -v cutoff="$cutoff" '
        /accepted/ && /email:/ {
            gsub(/\r/, "");
            ts = $1 " " $2;
            gsub(/-/, "/", ts);
            sub(/\..*/, "", ts);
            if (cutoff != "" && ts < cutoff) next;
            email = "";
            for (i = 1; i <= NF; i++) {
                if ($i == "email:" && i < NF) { email = $(i+1); break; }
            }
            if (email == "") next;
            ip = "";
            for (i = 1; i <= NF; i++) {
                if ($i == "from" && i < NF) {
                    raw = $(i+1);
                    sub(/^(tcp|udp):/, "", raw);
                    if (raw ~ /^\[/) {
                        sub(/^\[/, "", raw); sub(/\].*/, "", raw); sub(/^::ffff:/, "", raw);
                    } else {
                        sub(/:.*/, "", raw);
                    }
                    n = split(raw, oct, ".");
                    ip = (n == 4) ? (oct[1] "." oct[2]) : raw;
                    break;
                }
            }
            if (ip == "") next;
            t = $2; sub(/\..*/, "", t);
            key = email SUBSEP ip;
            if (!(key in seen)) { seen[key] = 1; count[email]++; }
            last[email] = t;
        }
        END {
            for (u in count) print u "|" count[u] "|" last[u];
        }
    ')
fi

# 3. Kumpulkan sesi aktif SSH (Dropbear + OpenSSH + OpenVPN) dalam 1 pass ringan
declare -A SSH_IP_COUNT
if (( ${#TRACK_SSH[@]} > 0 )); then
    declare -A DB_PID_USER SSH_PID_MATCH
    mapfile -t DB_PIDS < <(ps -eo pid=,ppid=,comm= 2>/dev/null | LC_ALL=C awk 'tolower($3) == "dropbear" && $2 != 1 {print $1}')
    mapfile -t SSH_SESSIONS < <(ps -eww -o pid=,ppid=,comm=,args= 2>/dev/null | LC_ALL=C awk '
    {
        pid=$1; ppid=$2; comm=tolower($3);
        cmd=""; for (i=4; i<=NF; i++) cmd = cmd (i==4 ? "" : " ") $i;
        if ((comm == "sshd" || comm == "sshd-session") && ppid == 1) listener[pid] = 1;
        if ((comm == "sshd" || comm == "sshd-session") && cmd ~ /@/) has_session[ppid] = 1;
        pids[NR]=pid; ppids[NR]=ppid; comms[NR]=comm; cmds[NR]=cmd;
    }
    END {
        for (i=1; i<=NR; i++) {
            if ((comms[i] == "sshd" || comms[i] == "sshd-session") && listener[ppids[i]]) {
                split(cmds[i], parts, /[ \t]+/);
                u = parts[2];
                if (u != "" && u !~ /^\[/) {
                    is_tty = (u ~ /@/) ? 1 : 0;
                    sub(/@.*/, "", u);
                    if (u != "root") {
                        active = (is_tty || has_session[pids[i]]) ? 1 : 0;
                        print pids[i], u, active;
                    }
                }
            }
        }
    }')

    NEEDED_PIDS=""
    for PID in "${DB_PIDS[@]}"; do
        [[ "$PID" =~ ^[0-9]+$ ]] && NEEDED_PIDS+=" ${PID}"
    done
    for ENTRY in "${SSH_SESSIONS[@]}"; do
        read -r PID USER ACTIVE <<< "$ENTRY"
        [[ "$PID" =~ ^[0-9]+$ ]] && [ "$ACTIVE" != "1" ] && NEEDED_PIDS+=" ${PID}"
    done

    if [ -n "$NEEDED_PIDS" ]; then
        while IFS='|' read -r svc pid user; do
            [[ "$pid" =~ ^[0-9]+$ ]] || continue
            [ "$svc" = "dropbear" ] && DB_PID_USER["$pid"]="$user"
            [ "$svc" = "sshd" ] && SSH_PID_MATCH["$pid"]=1
        done < <({
            [ -f "/var/log/auth.log.1" ] && [ -r "/var/log/auth.log.1" ] && tail -n 20000 /var/log/auth.log.1
            [ -f "/var/log/auth.log" ] && [ -r "/var/log/auth.log" ] && tail -n 20000 /var/log/auth.log
            [ -f "/var/log/secure" ] && [ -r "/var/log/secure" ] && tail -n 20000 /var/log/secure
            if command -v journalctl >/dev/null 2>&1; then
                if command -v timeout >/dev/null 2>&1; then
                    timeout 4s journalctl -t dropbear -t sshd -t sshd-session --since "72 hours ago" -n 10000 --no-pager
                else
                    journalctl -t dropbear -t sshd -t sshd-session --since "72 hours ago" -n 10000 --no-pager
                fi
            fi
        } 2>/dev/null | LC_ALL=C awk -v pid_list="$NEEDED_PIDS" '
            BEGIN { n = split(pid_list, arr, /[ \t]+/); for (i = 1; i <= n; i++) if (arr[i] != "") want[arr[i]] = 1; }
            {
                gsub(/\r/, "");
                lc = tolower($0);
                if (lc !~ /(auth succeeded|accepted )/) next;
                svc = ""; pid = "";
                for (i = 1; i <= NF; i++) {
                    tok = tolower($i);
                    if (tok ~ /(^|\/)(dropbear|sshd|sshd-session)\[[0-9]+\]:$/) {
                        sub(/^.*\//, "", tok);
                        svc = tok; sub(/\[.*/, "", svc);
                        pid = tok; sub(/^.*\[/, "", pid); sub(/\]:$/, "", pid);
                        break;
                    }
                }
                if (pid == "" || !(pid in want)) next;
                found = 0; user = "";
                for (i = 1; i <= NF; i++) {
                    if ($i == "succeeded" || $i == "Accepted") found = 1;
                    if (found && $i == "for" && i < NF && user == "") {
                        user = $(i+1); gsub(/[\047"]/, "", user); break;
                    }
                }
                if (user != "") { key = (svc == "dropbear" ? "dropbear" : "sshd") "|" pid; latest[key] = user; }
            }
            END { for (k in latest) print k "|" latest[k]; }
        ')
    fi

    for PID in "${DB_PIDS[@]}"; do
        [[ "$PID" =~ ^[0-9]+$ ]] || continue
        u="${DB_PID_USER["$PID"]:-}"
        is_valid_user "$u" && SSH_IP_COUNT["$u"]=$(( ${SSH_IP_COUNT["$u"]:-0} + 1 ))
    done
    for ENTRY in "${SSH_SESSIONS[@]}"; do
        read -r PID u ACTIVE <<< "$ENTRY"
        [[ "$PID" =~ ^[0-9]+$ ]] || continue
        is_valid_user "$u" || continue
        if [ "$ACTIVE" = "1" ] || [ -n "${SSH_PID_MATCH["$PID"]:-}" ]; then
            SSH_IP_COUNT["$u"]=$(( ${SSH_IP_COUNT["$u"]:-0} + 1 ))
        fi
    done
    for ovpn_log in "/etc/openvpn/server/openvpn-tcp.log" "/etc/openvpn/server/openvpn-udp.log"; do
        if [ -f "$ovpn_log" ] && [ -r "$ovpn_log" ]; then
            while IFS= read -r u; do
                is_valid_user "$u" && SSH_IP_COUNT["$u"]=$(( ${SSH_IP_COUNT["$u"]:-0} + 1 ))
            done < <(LC_ALL=C awk -F',' '{gsub(/\r/, "")} $1 == "CLIENT_LIST" && $2 != "" {print $2}' "$ovpn_log")
        fi
    done
fi

write_status_json() {
    local proto="$1" u="$2" on_ip="$3" lim_ip="$4" usage_b="$5" quota_b="$6" last_login="$7"
    local rem_b="0"
    if [[ "$quota_b" =~ ^[0-9]+$ ]] && [[ "$usage_b" =~ ^[0-9]+$ ]] && [ "$quota_b" != "0" ]; then
        if (( ${#quota_b} <= 18 && ${#usage_b} <= 18 )); then
            local q=$((10#$quota_b)) us=$((10#$usage_b))
            rem_b=$(( q > us ? q - us : 0 ))
        else
            rem_b=$(LC_ALL=C awk -v q="$quota_b" -v u="$usage_b" 'BEGIN { r = q - u; if (r < 0) r = 0; printf "%.0f", r }')
        fi
    fi
    local tmp="${STATUS_DIR}/.${proto}-${u}.json.tmp.$$"
    local dst="${STATUS_DIR}/${proto}-${u}.json"
    printf '{"online_ip":%s,"limit_ip":%s,"usage_b":%s,"quota_b":%s,"remain_b":%s,"last_login":"%s","updated_at":%s}\n' \
        "$on_ip" "$lim_ip" "$usage_b" "$quota_b" "$rem_b" "$last_login" "$NOW_TS" > "$tmp"
    chmod 644 "$tmp"
    mv -f "$tmp" "$dst"
}

# 4. Tulis snapshot JSON atomik per akun
for u in "${!TRACK_SSH[@]}"; do
    on_ip="${SSH_IP_COUNT["$u"]:-0}"
    lim_ip=$(read_num_file "/etc/kyt/limit/ssh/ip/${u}")
    usage_b=$(read_num_file "/etc/limit/ssh/${u}")
    quota_b=$(read_num_file "/etc/kyt/limit/ssh/quota/${u}")
    write_status_json "ssh" "$u" "$on_ip" "$lim_ip" "$usage_b" "$quota_b" "-"
done

for u in "${!TRACK_TROJAN[@]}"; do
    on_ip="${XRAY_IP_COUNT["$u"]:-0}"
    lim_ip=$(read_num_file "/etc/kyt/limit/trojan/ip/${u}")
    usage_b=$(read_num_file "/etc/limit/trojan/${u}")
    quota_b=$(read_num_file "/etc/trojan/${u}")
    last_t="${XRAY_LAST_LOGIN["$u"]:--}"
    write_status_json "trojan" "$u" "$on_ip" "$lim_ip" "$usage_b" "$quota_b" "$last_t"
done

for u in "${!TRACK_VLESS[@]}"; do
    on_ip="${XRAY_IP_COUNT["$u"]:-0}"
    lim_ip=$(read_num_file "/etc/kyt/limit/vless/ip/${u}")
    usage_b=$(read_num_file "/etc/limit/vless/${u}")
    quota_b=$(read_num_file "/etc/vless/${u}")
    last_t="${XRAY_LAST_LOGIN["$u"]:--}"
    write_status_json "vless" "$u" "$on_ip" "$lim_ip" "$usage_b" "$quota_b" "$last_t"
done

for u in "${!TRACK_VMESS[@]}"; do
    on_ip="${XRAY_IP_COUNT["$u"]:-0}"
    lim_ip=$(read_num_file "/etc/kyt/limit/vmess/ip/${u}")
    usage_b=$(read_num_file "/etc/limit/vmess/${u}")
    quota_b=$(read_num_file "/etc/vmess/${u}")
    last_t="${XRAY_LAST_LOGIN["$u"]:--}"
    write_status_json "vmess" "$u" "$on_ip" "$lim_ip" "$usage_b" "$quota_b" "$last_t"
done
ACCOUNT_STATS_EOF
chmod 0755 /usr/local/sbin/account-stats-updater

cat > /etc/systemd/system/account-stats.service << 'EOF'
[Unit]
Description=Lightweight Real-Time VPN Account Status Collector
After=network.target

[Service]
Type=oneshot
Nice=19
IOSchedulingClass=idle
ExecStart=/usr/local/sbin/account-stats-updater
EOF

cat > /etc/systemd/system/account-stats.timer << 'EOF'
[Unit]
Description=Run Account Status Collector every 15 seconds

[Timer]
OnBootSec=10s
OnUnitActiveSec=15s
AccuracySec=2s
Unit=account-stats.service

[Install]
WantedBy=timers.target
EOF

systemctl daemon-reload
systemctl enable --now account-stats.timer >/dev/null 2>&1 || true
/usr/local/sbin/account-stats-updater >/dev/null 2>&1 || true
print_success "Install Real-Time Account Status"
}

# RESTART ALL SERVICE
function enable_services(){
clear
print_install "Enable Service"
systemctl daemon-reload
systemctl start netfilter-persistent
systemctl enable --now rc-local >/dev/null 2>&1
systemctl enable --now cron
systemctl enable --now netfilter-persistent
systemctl enable --now account-stats.timer >/dev/null 2>&1 || true
systemctl enable --now server-sldns server-sldns-v2ray >/dev/null 2>&1 || true
systemctl restart nginx
systemctl restart xray
systemctl restart cron
systemctl restart haproxy
print_success "Enable Service" 
}

function instal(){
clear
first_setup
nginx_install
haproxy_install
settings_debconf
base_package
make_folder_xray
pasang_domain
pasang_ssl
install_xray
ssh
udp_mini
ins_SSHD
ins_dropbear
ins_vnstat
ins_openvpn
ins_backup
ins_swab
ins_epro
ins_udp
ins_slowdns
ins_restart
menu
profile
ins_realtime_status
enable_services
restart_system
}

instal
rm -rf /root/menu
rm -rf /root/*.zip
rm -rf /root/*.sh
rm -f /root/domain /root/scdomain /root/nsdomain
clear
echo "" | tee -a /root/install.log
echo "░██████╗░█████╗░░██████╗░░█████╗░██╗░░██╗"| tee -a /root/install.log
echo "██╔════╝██╔══██╗██╔════╝░██╔══██╗██║░██╔╝"| tee -a /root/install.log
echo "╚█████╗░██║░░██║██║░░██╗░██║░░██║█████═╝░"| tee -a /root/install.log
echo "░╚═══██╗██║░░██║██║░░╚██╗██║░░██║██╔═██╗░"| tee -a /root/install.log
echo "██████╔╝╚█████╔╝╚██████╔╝╚█████╔╝██║░╚██╗"| tee -a /root/install.log
echo "╚═════╝░░╚════╝░░╚═════╝░░╚════╝░╚═╝░░╚═╝"| tee -a /root/install.log
echo "██████╗░███████╗████████╗███████╗██╗░░██╗"| tee -a /root/install.log
echo "██╔══██╗██╔════╝╚══██╔══╝██╔════╝██║░██╔╝"| tee -a /root/install.log
echo "██████╔╝█████╗░░░░░██║░░░█████╗░░█████═╝░"| tee -a /root/install.log
echo "██╔═══╝░██╔══╝░░░░░██║░░░██╔══╝░░██╔═██╗░"| tee -a /root/install.log
echo "██║░░░░░███████╗░░░██║░░░███████╗██║░╚██╗"| tee -a /root/install.log
echo "╚═╝░░░░░╚══════╝░░░╚═╝░░░╚══════╝╚═╝░░╚═╝"| tee -a /root/install.log
echo "" | tee -a /root/install.log
secs_to_human "$(($(date +%s) - ${start}))" | tee -a /root/install.log
echo -e "${green}Script Successfull Installed" | tee -a /root/install.log
if [ -s /etc/slowdns/server.pub ]; then
    echo -e "SlowDNS NS   : $(cat /etc/slowdns/nsdomain 2>/dev/null)" | tee -a /root/install.log
    echo -e "SlowDNS Key  : $(cat /etc/slowdns/server.pub 2>/dev/null)" | tee -a /root/install.log
    echo -e "SlowDNS Port : UDP 53/5300 (SSH), UDP 5301 (V2Ray) | Switch: sldns-mode [ssh|v2ray|status]" | tee -a /root/install.log
fi
read -p "$( echo -e "Press ${YELLOW}[ ${NC}${YELLOW}Enter${NC} ${YELLOW}]${NC} For Reboot")"
reboot
