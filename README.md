# car-racing-game-assembly
🏎️ Bonut Paint Hai: Street Racing Edition
A retro-style 3-lane racing game developed entirely in 8086 Assembly Language. This project demonstrates low-level system programming concepts including direct video memory manipulation, hardware interrupt handling, and sound generation using the Programmable Interval Timer (PIT).

🎮 Game Overview
Drive your car through traffic, collect coins for points, and grab fuel tanks to keep your engine running! The game features a dynamic difficulty system, animated roadside trees, moving road markings, and a background soundtrack.

Key Features

Dynamic Graphics: Smooth road and tree animations rendered via direct video memory (0xB800).


Resource Management: A fuel system that requires constant replenishment while driving.


Soundtrack & SFX: Background "racing bassline" music and unique sound effects for coin collection, refueling, and crashes.



Difficulty Modes: Choose between Easy (Normal speed/fuel) and Hard (Fast speed/high fuel drain).


Custom Interrupts: Keyboard handling via ISR (Interrupt Service Routine) hooking for responsive controls.

🛠️ How to Run
Since this is a 16-bit DOS program (.COM format), you will need an emulator like DOSBox.

Clone the Repository:

Bash

git clone https://github.com/yourusername/bonut-paint-hai.git
Assemble the Code: You will need NASM or a similar assembler.

Bash

nasm P2.asm -o P2.com
Run in DOSBox:

Open DOSBox.

Mount your project directory: mount c C:\path\to\game

Switch to drive C: C:

Run the executable: P2.com

🧩 Game Mechanics
Scoring & Survival
Coins: +100 Score.

Fuel: +50 Fuel.

Game Over Conditions:

Crash: Hitting an obstacle car reduces health or ends the run instantly.


Empty Fuel: If the fuel bar reaches zero, the car stops.

UI Elements
Scoreboard: Displays current score at the top left.


Fuel Bar: Visual gauge that changes color (Green -> Yellow -> Red) as fuel depletes.


Player Details: Custom input screen for Player Name and ID at startup.

💻 Technical Implementation
This project was built to showcase mastery of the 8086 microprocessor architecture:

Video Memory: The game writes directly to the VGA memory buffer at segment 0xB800 for high-speed rendering of the car, road, and UI.


Interrupt Hooking: The default keyboard interrupt (INT 09h) is replaced with a custom ISR to handle multiple key presses and game states.


PIT Sound: The 8253 Programmable Interval Timer is manipulated to generate square waves for music notes and sound effects.


RNG: A Linear Congruential Generator (LCG) algorithm is used to randomize obstacle and item spawning.

👥 Credits
Developers:

Abdul Rafay (24L-0654)

Muhammad Qasim (24L-0600)

Course: Computer Organization & Assembly Language (COAL) Institution: FAST-NUCES
