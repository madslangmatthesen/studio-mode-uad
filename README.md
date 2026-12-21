# studio-mode-uad
Guide + bash script for starting and stopping UAD and SSL360 processes using Shortcuts on Mac

## Guide for using: 
1. download the ´ua-start.sh´ and ´ua-stop.sh´
2. edit both to include the programs you use (currently has SSL360 core, UA Connect, UA Mixer Engine and UA Mixer Helper).
3. add them to /Users/[USERNAME]/Scripts/
4. Open Shortcuts, make a new shortcut. I named mine "Out-of-Studio" and "Studio".
5. Select "Run Shell Script"
<img width="1196" height="184" alt="shortcuts" src="https://github.com/user-attachments/assets/dc270a4e-d3d0-4cc9-b2f0-dc14eda8d970" />
6. Add ´~/Scripts/ua-stop.sh´ using bash as shell. Do the same for the ´ua-start.sh´
   <img width="610" height="215" alt="shortcut" src="https://github.com/user-attachments/assets/a36c9abc-dd01-4ce4-a8ae-524f74098c96" />
7. Go to control center and add the shortcuts:
   <img width="1430" height="467" alt="Screenshot 2026-12-21 at 08 21 00" src="https://github.com/user-attachments/assets/0e6fd9b7-6a8c-4c76-8398-c27571f7c8c7" />
8. Test it out. Should turn the programs on and off. Remember to turn studio mode on before plugging into you studio setup.
9. enjoy free ram :)
