#!/bin/bash


LOG_DIR="./logs"

mkdir -p "$LOG_DIR"
hour=$(date +%H)

if [ "$hour" -ge 19 ] && [ "$hour" -lt 23 ]; then
    greeting="Good evening"
elif [ "$hour" -ge 12 ] && [ "$hour" -lt 19 ]; then 
    greeting="Good afternoon"
elif [ "$hour" -ge 5 ] && [ "$hour" -lt 12 ]; then
    greeting="Good morning"
else
    greeting="Up late working are we? "
fi

center() {
  local width=$(tput cols)
  local str="$1"
  local pad=$(( (width - ${#str}) / 2 ))
  printf "%*s%s\n" "$pad" "" "$str"
}

while true; do

    clear

    current_date=$(date +%Y.%m.%d)
    current_time=$(date +%H:%M)

    cat << "EOF"


     _                      _______                      _
  _dMMMb._              .adOOOOOOOOOba.              _,dMMMb_
 dP'  ~YMMb            dOOOOOOOOOOOOOOOb            aMMP~  `Yb
 V      ~"Mb          dOOOOOOOOOOOOOOOOOb          dM"~      V
          `Mb.       dOOOOOOOOOOOOOOOOOOOb       ,dM'
           `YMb._   |OOOOOOOOOOOOOOOOOOOOO|   _,dMP'
      __     `YMMM| OP'~"YOOOOOOOOOOOP"~`YO |MMMP'     __
    ,dMMMb.     ~~' OO     `YOOOOOP'     OO `~~     ,dMMMb.
 _,dP~  `YMba_      OOb      `OOO'      dOO      _aMMP'  ~Yb._
             `YMMMM\`OOOo     OOO     oOOO'/MMMMP'
     ,aa.     `~YMMb `OOOb._,dOOOb._,dOOO'dMMP~'       ,aa.
   ,dMYYMba._         `OOOOOOOOOOOOOOOOO'          _,adMYYMb.
  ,MP'   `YMMba._      OOOOOOOOOOOOOOOOO       _,adMMP'   `YM.
  MP'        ~YMMMba._ YOOOOPVVVVVYOOOOP  _,adMMMMP~       `YM
  YMb           ~YMMMM\`OOOOI`````IOOOOO'/MMMMP~           dMP
   `Mb.           `YMMMb`OOOI,,,,,IOOOO'dMMMP'           ,dM'
     `'                  `OObNNNNNdOO'                   `'
                           `~OOOOO~'       
                    ┏┓┳┓┏┓┳┳┓┏┓┏┳┓┓┏┏┓┳┳┏┓
                    ┃┃┣┫┃┃┃┃┃┣  ┃ ┣┫┣ ┃┃┗┓
                    ┣┛┛┗┗┛┛ ┗┗┛ ┻ ┛┗┗┛┗┛┗┛                                                                                                                                                 
EOF
    echo -e "A dev log"
    echo -e "Date: $current_date\n"
    echo -e "Time: $current_time\n"
    echo -e "*** LOG MENU ***\n\n"
    
    echo -e "$greeting, $USER :)\nWhat do you want to do?\n\n"

    echo "1. Add a new log entry"
    echo "2. View all logs"
    echo -e "3. Exit\n"

    read -p "Choose an option: " choice

    case $choice in
      1)
        log_file="${LOG_DIR}/$(date +%Y-%m-%d).txt"
        current_time=$(date +%H:%M:%S)
        read -p "Whats the title? " title
        read -p "Enter your log: " message

        {
          echo "[$current_time] $title"
          echo "$message"
          echo ""
        } >> "$log_file"

        echo "Appended log to: $log_file"
        ;; 

      2)
        echo "--- ALL LOGS ---"
        selected_file=$(ls "$LOG_DIR" | fzf --prompt="Select a log file: ")
        if [ -n "$selected_file" ]; then
          clear
          echo ""
          echo "----- $selected_file -----"
          cat "$LOG_DIR/$selected_file"
          echo "-------------------------"
          read -p "Press ENTER to return to the menu.."
        fi
        ;;
      3)
        echo "Goodbye!"
        break
        ;;
      *)
        read -p "Invalid Option, try again.."
        ;;
    esac
done