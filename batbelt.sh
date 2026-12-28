#!/bin/bash


#This script is a school project and it's purpose is to show how you can program
#a pentesting tool with muliple variables and take in commands and process it to get output data.
#Viewer discretion is advised.


case "$1" in
    --help)
        echo "BatBelt - Help"
        echo "How to use: ./batbelt.sh [alternative]"
        echo ""
        echo "Alternative:"
        echo "  --help       Display help options"
        echo "  --version    Display version"
        exit 0
        ;;

    --version)
        echo "BatBelt version 1.0"
        exit 0
        ;;

    "")
        # No argument, then continue
        ;;

    *)
        echo "[!] Unknown argument: $1"
        echo "Use --help to display available options."
        exit 1
        ;;
esac

#This code is made by Claude
 typewriter() {
         local text="$1"
         local delay="${2:-0.04}" #standard speed 0,04 sec

         for (( i=0; i<${#text}; i++ )); do
                 printf "%s" "${text:i:1}"
                 sleep "$delay"
         done
         printf "\n"

 }


#This checks if the program is running on Linux, if it is not, it will tell you that it will only work on Linux.

check_environment() {
    OS=$(uname -s)

    if [[ "$OS" != "Linux" ]]; then
        echo "[!] This script only work on Linux."
        echo "[INFO] Your OS is: $OS"
        exit 2
    fi

    echo "[OK] Operating system is Linux."

	 # Root-kontroll
    if [[ "$EUID" -eq 0 ]]; then
        echo "[!] Warning: The script is run as root."
        echo "[!] We recommend that BatBelt is run as default user."
    else
        echo "[OK] The script is run as default user."
    fi

    # Skrivbehörighetskontroll
    if [[ ! -w . ]]; then
        echo "[!] Error: The current directory lacks write permissions."
        exit 3
    fi

    echo "[OK] The current directory is writeable."


}


#This checks if the program nmap and curl is installed, if they are not, the program can't run like it is supposed to.
check_tools() {
    local missing=0

    for tool in nmap curl; do
        if ! command -v "$tool" > /dev/null 2>&1; then
            echo "[!] $tool missing. Install with: sudo apt install $tool"
            missing=1
        fi
    done

    if [ "$missing" -eq 1 ]; then
        echo "[!] BatBelt cannot start."
        exit 1
    fi

    echo "[+] All tools are available. BatBelt ready."
}

#This is calling for the functions above.
check_tools
check_environment



#This will be the start display
echo ""
typewriter "Welcome to BatBelt. This is a Bash Pentesting Toolkit."
echo ""
echo "One belt. Multiple Gadgets. One mission"
echo ""


# Ping sweep: loops through host 1-254 on the given network and pings each address once.
# Each ping runs in the background (&) so all hosts are checked at the same time.
# Pipeline for each ping:
#   grep "bytes from"  -> keep only replies (hosts that are up)
#   cut -d " " -f 4    -> split the line on spaces and take field 4 (the IP address)
#   tr -d ":"          -> remove the colon after the IP address
#   tee -a             -> show the result in the terminal and append it to the file

#THINGS TO DO: Saftey check with the ip address so it just responds to IP addresses and correct ones AND
#make the output of EchoLocation go to casefiles/ who will be stored inside BatVault. Create BatVault.
EchoLocation() {
	echo "Please enter network address. Use the format 10.x.x.: "
	read IP

	echo "Starting Sweep...."
	for i in {1..254} ;do (ping -c 1 "${IP}$i" | grep "bytes from" | cut -d " " -f 4 | tr -d ":" | tee -a testfil.txt &) ;



	done
	wait


}

#This function make sure that EchoLocation get a file who we can store in BatVault.
EchoLocation_files() {
    if [[ -f testfil.txt ]]; then
        echo "=== EchoLocation - Result ==="
        cat testfil.txt
    else
        echo "No EchoLocation-data was found. Run EchoLocation first!"
    fi
}


#NightVision is running a portscanning device called nmap who checks services and open ports by sending packets
#who reveal information about the target.
#Pipeline for each search:
#	-sT is for a TCP connect scan, it will make the whole 3 way handshake to check if the port is open.
#	-sV is for service version, it tells us what service is running on the host.
#	grep "open" is to filter out that we only want information about open ports.
#	tee -a will show the results in the terminal and append it to the file that comes after.



NightVision() {
	echo "Please enter target address. Use the whole IP address: "
	read IP_Address

	echo "Start Scanning network..."
	nmap -sT -sV "${IP_Address}" | grep "open" | tee -a testfil_nmap.txt



}

#This funcion make sure that NightVision get a file who we can store in BatVault.
NightVision_files() {
    if [[ -f testfil_nmap.txt ]]; then
        echo "=== NightVision - Result ==="
        cat testfil_nmap.txt
    else
        echo "No NightVision-data was found. Run NightVision first!"
    fi
}


#BatFang is a tool used to get information about a URL address. It will fetch the URL that the user
#types in and then it will show what the URL looks like using code.
# We have filtered this search to only show what server it runs on.
#	-I will send a GET-request and will recieve the whole page, then is will show the header and 
#	the whole HTML content.
#	grep "Server" will filter out and look for the word Server and deliver that content.
#	tee -a will use that content to show it to the user using the program and also save it in a file.


BatFang() {
	echo "Please enter the URL you want to search. Please use HTTP."
	read URL_Address

	echo "Starting up the BatFang.."
	curl -I "${URL_Address}" | grep "Server" | tee -a testfil_curl.txt



}


#This funcion make sure that BatFang get a file who we can store in BatVault.
BatFang_files() {
    if [[ -f testfil_curl.txt ]]; then
        echo "=== BatFang - Resultat ==="
        cat testfil_curl.txt
    else
        echo "No BatFang-data was found. Run BatFang first!"
    fi
}






BatVault() {
    echo "Welcome to the BatVault. Here you will find your previous searches and saved files."
    echo "Please select what files you wish to open: "
    clear
    local PS3="Välj vilken fil du vill visa: "
    options=("EchoLocation" "NightVision" "BatFang" "Tillbaka")
    select choice in "${options[@]}"; do
        case $choice in
            "EchoLocation")
                EchoLocation_files
                ;;
            "NightVision")
                NightVision_files
                ;;
            "BatFang")
                BatFang_files
                ;;
            "Tillbaka")
                break
                ;;
            *)
                echo "Ogiltigt val, försök igen."
                ;;
        esac
    done
}



PS3="Welcome to BatShell, Please select an option: "

select option in EchoLocation NightVision BatFang BatVault Exit
do
	case $option in
		"EchoLocation")
			EchoLocation;;
		"NightVision")
			NightVision;;
		"BatFang")
			BatFang;;
		"BatVault")
			BatVault;;
		"Exit")
			typewriter "Exiting program.."
			break;;
		*)
		typewriter "It hurt itself in its confusion!"
		typewriter "Please choose another option." ;;
	esac
done

echo ""


