# Student Grades & Course Management System

A console academic management system written in C++17: students, courses, grades, GPA and course reports, with file-based storage and no external dependencies.

## ملخص بالعربي

نظام إدارة أكاديمي بسيط مكتوب بـ C++ يشتغل من سطر الأوامر: إضافة وتعديل وحذف الطلبة والكورسات، تسجيل الدرجات، حساب المعدل التراكمي (GPA)، وتقرير لكل كورس. البيانات بتتخزن في ملفات نصية (`data/database.txt` و`data/backup.txt`) وبتتحفظ عند الخروج من البرنامج بخيار Save and Exit. الريبو مفيهوش أي بيانات طلبة حقيقية: فيه ملف بيانات تجريبية بأسماء وأكواد وهمية في `data/sample/`. شرح القوائم وصيغة ملف البيانات: [`docs/USAGE.md`](docs/USAGE.md).

## Features

- One console menu with 13 options: students, courses, grades, reports, save and exit.
- Students: add, edit (year and enrolled courses), delete, find by ID with a printed report.
- Courses: add, edit (ID, title, credit hours, a student's grade), delete, find by ID.
- Grades: record a grade for a student in a course, or update it if one already exists.
- Course report: course ID, title, credit hours and a table of student ID, name and grade.
- Student GPA: credit-weighted average on a 4.0 scale (percentage grade × 4 / 100).
- Duplicate IDs are rejected; enrolling a student in a course that does not exist is refused.
- Numeric input is validated in a loop instead of trusting `cin`.
- If an ID is not found, the menu offers to add the missing student or course on the spot.
- File-based storage: the whole database is saved to `data/database.txt` and a second copy to `data/backup.txt` on exit.

## Tech stack

- C++17, standard library only (no third-party libraries, no package manager)
- Plain-text storage: `data/database.txt` (the database), `data/backup.txt` (second copy written on every save)
- `g++` on Linux, MinGW-w64 `g++` on Windows
- `Makefile` plus small `.sh` / `.bat` helpers in `scripts/`

## Folder map

```
.
├── src/                          Implementation files
│   ├── main.cpp                  Menu loop, load on start, save on exit
│   ├── student.cpp               Student add / edit / delete / find / GPA
│   ├── course.cpp                Course add / edit / delete / find / grade recording / report
│   ├── storage.cpp               Reading and writing data/database.txt
│   └── utils.cpp                 Input helpers (int, double, string)
├── include/                      Headers for the files in src/
│   ├── student.h, course.h, storage.h, utils.h
├── data/                         Runtime storage
│   ├── database.txt              Created by the program (git-ignored)
│   ├── backup.txt                Second copy written on save (git-ignored)
│   └── sample/
│       └── sample_database.txt   Fictional demo data, 4 students and 6 courses
├── release/
│   └── Release.zip               Prebuilt Windows x64 binary (academic_system.exe)
├── scripts/
│   ├── build.sh, build.bat       Build from source
│   └── run.sh, run.bat           Build if needed, seed the sample data, run
├── docs/
│   └── USAGE.md                  Menu walkthrough and data file format
├── Makefile
└── .gitignore
```

## Build

Requirements: a C++17 compiler. Linux: `g++`. Windows: MinGW-w64 with `g++` on `PATH`.

Linux / macOS:

```bash
make
```

or

```bash
./scripts/build.sh
```

Windows:

```bat
scripts\build.bat
```

Both compile `src/*.cpp` with `-Iinclude` and write the binary to the repo root (`academic_system` / `academic_system.exe`). The manual equivalent is:

```bash
g++ -std=c++17 -Iinclude src/*.cpp -o academic_system
```

## Run

The program reads `data/database.txt` relative to the working directory, so start it from the repo root.

```bash
./academic_system        # Linux
scripts\run.bat          # Windows
```

First run with demo data:

```bash
cp data/sample/sample_database.txt data/database.txt
./academic_system
```

`scripts/run.sh` and `scripts/run.bat` do that copy for you when `data/database.txt` is missing. If the file is absent the program still starts, prints that it could not open the file, and creates it when you save.

## Try the prebuilt build

`release/Release.zip` contains `academic_system.exe` for Windows x64. Unzip it, put a `data\` folder with `database.txt` next to it, and run it from that folder. The binary was built from this source; rebuild with `scripts\build.bat` if you want it to match the current tree exactly.

## Data file

The format is line-based and documented in [`docs/USAGE.md`](docs/USAGE.md#data-file-format). The program rewrites both files in full on every save, so do not edit them while it is running.

## Notes on this repository

- No real student records are committed. `data/database.txt` and `data/backup.txt` are git-ignored; the demo file in `data/sample/` uses fictional names and IDs.
- The grade → GPA conversion is `percentage / 100 × 4.0` weighted by credit hours.
- Data is only written when you pick option 13 (Save and Exit). Closing the window loses the session.

## About

Built by Ahmed Abass as a C++ course project, later reorganized and documented.
