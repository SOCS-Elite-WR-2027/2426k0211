# C++ Compiler Setup on Windows using VS Code

> **Purpose:** This guide helps beginners set up a C++ development environment on Windows using **Visual Studio Code + MSYS2 + GCC/G++** and open the provided C++ boilerplate project.

---

## 📌 What We Are Setting Up

By the end of this setup, your computer will have:

- Visual Studio Code
- Microsoft C/C++ Extension
- MSYS2
- GCC / G++ C++ Compiler
- Windows Environment Variable configuration
- A ready-to-use C++ boilerplate project

### Setup Flow

```text
Install VS Code
      ↓
Install C/C++ Extension
      ↓
Install MSYS2
      ↓
Install GCC / G++
      ↓
Add GCC to Windows PATH
      ↓
Verify C++ Compiler
      ↓
Download Boilerplate ZIP
      ↓
Extract / Unzip the ZIP
      ↓
Open Project Folder in VS Code
      ↓
Compile and Run
```

---

# Step 1 — Install Visual Studio Code

Visual Studio Code is the editor we will use to write and run our C++ programs.

### Download VS Code

Open the official website:

https://code.visualstudio.com/

Download the **Windows** version and install it.

### After installation

Open:

**Visual Studio Code**

You should see the VS Code editor.

---

# Step 2 — Install the C/C++ Extension

The C/C++ extension provides C++ language support inside VS Code.

### Open Extensions

Press:

```text
Ctrl + Shift + X
```

Search for:

```text
C/C++
```

Select:

**C/C++ — Microsoft**

Click:

```text
Install
```

### Check

After installation, the extension should appear under your installed extensions.

---

# Step 3 — Install MSYS2

MSYS2 provides the GCC/G++ compiler and the required development tools.

### Download MSYS2

Download the MSYS2 installer from the official MSYS2 project.

Example installer:

```text
msys2-x86_64-20261120.exe
```

Complete the installation using the default location:

```text
C:\msys64
```

> **Important:** If you change the installation location, the compiler path used later will also be different.

---

# Step 4 — Open the MSYS2 UCRT64 Terminal

After installing MSYS2:

1. Open the Windows Start Menu.
2. Search for:

```text
MSYS2 UCRT64
```

3. Open **MSYS2 UCRT64**.

You should see a terminal window.

---

# Step 5 — Install the GCC / G++ Compiler

Inside the **MSYS2 UCRT64 terminal**, run:

```bash
pacman -S --needed mingw-w64-ucrt-x86_64-gcc
```

Press:

```text
Enter
```

If MSYS2 asks:

```text
Proceed with installation? [Y/n]
```

Type:

```text
Y
```

Then press:

```text
Enter
```

Wait for the installation to finish.

---

# Step 6 — Verify the C++ Compiler

Inside the same MSYS2 UCRT64 terminal, run:

```bash
g++ --version
```

If you see GCC/G++ version information, the compiler has been installed successfully.

Example:

```text
g++ (Rev..., Built by MSYS2 project) ...
```

Your C++ compiler is now installed.

---

# Step 7 — Add the C++ Compiler to Windows PATH

We need to tell Windows where the `g++` compiler is located.

For a default MSYS2 installation, the path is:

```text
C:\msys64\ucrt64\bin
```

---

## Add the Path

Press:

```text
Windows + S
```

Search:

```text
Environment Variables
```

Select:

**Edit the system environment variables**

The **System Properties** window will open.

Click:

```text
Environment Variables
```

---

## Edit User PATH

Under:

**User variables for your username**

find:

```text
Path
```

Select it and click:

```text
Edit
```

Click:

```text
New
```

Add:

```text
C:\msys64\ucrt64\bin
```

Then click:

```text
OK
```

Click **OK** again to close the Environment Variables window.

Click **OK** again to close System Properties.

---

# Step 8 — Restart VS Code

Close VS Code completely.

Then open VS Code again.

> **Important:** Restarting VS Code is necessary because VS Code needs to reload the updated Windows PATH.

---

# Step 9 — Verify G++ Inside VS Code

Open VS Code.

Open the integrated terminal:

```text
Ctrl + `
```

or use:

```text
Terminal → New Terminal
```

Run:

```bash
g++ --version
```

If the GCC/G++ version appears, Windows and VS Code can now find the C++ compiler.

---

# Step 10 — Download the C++ Boilerplate Project

Now use the **provided C++ boilerplate ZIP file**.

For example:

```text
cpp-boilerplate.zip
```

Download the ZIP file provided by your instructor/course/project.

---

# Step 11 — Extract the Boilerplate ZIP

Go to the location where you downloaded the ZIP file.

For example:

```text
Downloads
```

Right-click:

```text
cpp-boilerplate.zip
```

Select:

```text
Extract All...
```

Choose where you want to keep the project.

For example:

```text
Documents
└── C++ Projects
    └── cpp-boilerplate
```

Click:

```text
Extract
```

---

# Step 12 — Open the Boilerplate Project Folder in VS Code

Open VS Code.

Select:

```text
File → Open Folder
```

Navigate to the extracted boilerplate folder.

Select the **project folder**.

For example:

```text
cpp-boilerplate
```

Click:

```text
Select Folder
```

---

## ⚠️ Important

Do **not** open the ZIP file directly.

Do **not** randomly open a file from inside the ZIP.

First:

```text
ZIP
 ↓
Extract
 ↓
Project Folder
 ↓
Open Project Folder in VS Code
```

Your VS Code Explorer should now show the project files.

Example:

```text
cpp-boilerplate
│
├── src
│   └── main.cpp
│
├── README.md
│
└── ...
```

The exact folder structure may be different depending on the boilerplate provided.

---

# Step 13 — Open the C++ Source File

Inside the VS Code Explorer, locate the `.cpp` file.

For example:

```text
main.cpp
```

Open it.

You can now see the C++ boilerplate code.

---

# Step 14 — Open the Project Terminal

In VS Code, open:

```text
Terminal → New Terminal
```

Make sure the terminal is working inside your **project folder**.

For example:

```text
PS C:\Users\Student\Documents\C++ Projects\cpp-boilerplate>
```

or:

```text
C:\Users\Student\Documents\C++ Projects\cpp-boilerplate>
```

The important part is that you are inside the project directory.

---

# Step 15 — Compile the C++ Program

If your source file is:

```text
main.cpp
```

run:

```bash
g++ main.cpp -o main.exe
```

This command means:

```text
g++       → C++ compiler
main.cpp  → C++ source file
-o        → create an output file
main.exe  → executable program
```

If there are no errors, compilation was successful.

---

# Step 16 — Run the C++ Program

Run:

```bash
.\main.exe
```

The program output should appear in the terminal.

Example:

```text
Hello, World!
```

🎉 Your C++ environment is working.

---

# ✅ Final Setup Check

Before starting your C++ practice, verify these items:

| Component | Status |
|---|---|
| Visual Studio Code | ✅ Installed |
| C/C++ Extension | ✅ Installed |
| MSYS2 | ✅ Installed |
| GCC/G++ | ✅ Installed |
| Windows PATH | ✅ Configured |
| `g++ --version` | ✅ Working |
| Boilerplate ZIP | ✅ Extracted |
| Project Folder | ✅ Opened in VS Code |
| `.cpp` file | ✅ Opened |
| Compilation | ✅ Working |
| Program Execution | ✅ Working |

---

# 🧪 Quick Test

Create or open:

```text
main.cpp
```

Use a simple test program:

```cpp
#include <iostream>

int main() {
    std::cout << "C++ Setup Successful!" << std::endl;
    return 0;
}
```

Compile:

```bash
g++ main.cpp -o main.exe
```

Run:

```bash
.\main.exe
```

Expected output:

```text
C++ Setup Successful!
```

If you see this message, your basic C++ setup is ready.

---

# 🔧 Common Setup Problems

## `g++ is not recognized`

If you see an error similar to:

```text
'g++' is not recognized as an internal or external command
```

Check that this path was added to Windows PATH:

```text
C:\msys64\ucrt64\bin
```

Then completely restart VS Code.

Try again:

```bash
g++ --version
```

---

## `main.cpp: No such file or directory`

This usually means your terminal is not inside the project folder.

Check your current directory and make sure the `.cpp` file is actually there.

Then run:

```bash
g++ main.cpp -o main.exe
```

---

## `.\main.exe` does not work

First compile the program:

```bash
g++ main.cpp -o main.exe
```

Then run:

```bash
.\main.exe
```

---

# 🤖 Using an AI Agent to Understand the Setup

You can paste the following prompt into your AI coding assistant/agent if you are confused during setup.

```text
I am a beginner learning C++ on Windows.

I am setting up C++ using:

- Visual Studio Code
- Microsoft C/C++ Extension
- MSYS2
- UCRT64
- GCC/G++ compiler

My setup process is:

1. Install VS Code.
2. Install the Microsoft C/C++ extension.
3. Install MSYS2.
4. Open MSYS2 UCRT64.
5. Install GCC using:

   pacman -S --needed mingw-w64-ucrt-x86_64-gcc

6. Verify:

   g++ --version

7. Add:

   C:\msys64\ucrt64\bin

   to the Windows PATH.

8. Restart VS Code.
9. Verify g++ using:

   g++ --version

10. Extract the provided C++ boilerplate ZIP.
11. Open the extracted project folder in VS Code.
12. Open the C++ source file.
13. Open the VS Code terminal.
14. Compile the program.
15. Run the generated .exe file.

Explain each step to me like I am a school student.

Do not skip steps.

For every step, explain:
- What I am doing
- Why I am doing it
- What I should see
- What command I should type
- What the expected result is
- What I should do if an error occurs

Do not change my setup unnecessarily.

If there is an error, first explain what the error means, then give me the exact steps to fix it.

Only focus on the C++ setup and boilerplate project setup.
```

---

# 📁 Recommended Project Location

You can keep your C++ projects in one folder.

For example:

```text
Documents
└── C++ Projects
    │
    ├── cpp-boilerplate
    │
    ├── practice
    │
    ├── arrays
    │
    ├── strings
    │
    └── dsa
```

This keeps your C++ projects organized.

---

# 🚀 Setup Complete

The setup process is now:

```text
Windows
   │
   ├── VS Code
   │
   ├── C/C++ Extension
   │
   └── MSYS2
          │
          └── UCRT64
                │
                └── GCC / G++
                       │
                       └── Windows PATH
                              │
                              └── VS Code Terminal
                                     │
                                     └── C++ Boilerplate
                                            │
                                            ├── Compile
                                            │
                                            └── Run
```

Once this setup is completed successfully, the computer is ready for C++ development.

**This README covers the setup process only.**
It does not cover C++ programming lessons, DSA, competitive programming, or advanced compiler configuration.
