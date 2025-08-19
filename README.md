# 🐙 Prometheus 🐙  
  
Prometheus is a simple interactive Bash script for logging daily project notes.    
It creates timestamped log entries, stores them by date, and allows you to view logs with a simple terminal UI.  
  
---  

## ✍🏻 About  

I wrote this script for my final exam/project. For my final exam (software development)  
i had 30 days to make a project. One of the requirements of the exam was that we had to log  
everyday of the project, about what we did, when we did it, and include it in the final report.  
I made this terminal app for easy logging of my thoughts and process.  
I still use this app alot, and thought that maybe others could benefit from it aswell.  
Enjoy!  

---  
    
## ✨ Features  
- 📂 Saves logs into a `./logs` directory (auto-created if missing).  
- ⏰ Auto-detects the time of day and greets you accordingly.  
- 🖥️ ASCII art header for a retro vibe.  
- 📝 Add new log entries with title and message.  
- 📖 Browse and view past logs (integrates with [fzf](https://github.com/junegunn/fzf) for file selection).  
- 🔄 Runs in a simple interactive menu loop.  
  
---  
  
## 📦 Requirements  
- **Bash** (v4+ recommended)  
- **fzf** (for interactive log selection, optional but recommended)  
  
---  
  
## 🚀 Usage  
  
1. Clone or copy the script to your project folder.  
2. Make it executable: `chmod +x prometheus.sh`
3. Run it: `./prometheus.sh`

---  
  
## 📂 Log Storage  

- Logs are stored inside ./logs/ relative to where the script runs.
- Each day has its own log file:
  logs/2025-08-19.txt
- Entries are appended in the format:
  [HH:MM:SS] Title
  Message body

---  

## 📸 Screenshots  


<img width="468" height="637" alt="Screenshot 2025-06-08 at 14 34 58" src="https://github.com/user-attachments/assets/a660150b-9730-4646-8a15-fdab8e9c023a" />

