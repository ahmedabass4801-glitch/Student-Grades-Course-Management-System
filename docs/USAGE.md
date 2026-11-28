# Usage guide

## Menu

Start the program from the repo root (see the README), then pick a number:

| # | Option | What it does |
|---|--------|--------------|
| 1 | Add Student | Asks for ID, name, year and how many courses. Each course ID must already exist, otherwise the student is not added. Duplicate student IDs are rejected. |
| 2 | Add Course | Asks for course ID, title, credit hours and an optional list of `student ID + grade` pairs. Duplicate course IDs are rejected. |
| 3 | Record/Update Grade | Course ID first, then student ID. If the student already has a grade in that course, it offers to update it. |
| 4 | Print Course Report | Course ID, title, credit hours and a table of student ID, name and grade. |
| 5 | Print Student GPA | Prints the credit-weighted GPA on a 4.0 scale. |
| 6 | Find Student By ID | Prints the student's name, ID, year and enrolled courses. Offers to add the student if the ID is unknown. |
| 7 | Find Course By ID | Same as option 4 for one course. |
| 8 | Print Course Report | Identical to option 4 (the menu lists it twice). |
| 9 | Edit Student Data | Change the year, add a course, or remove a course. |
| 10 | Edit Course Data | Change the course ID, title, credit hours, or one student's grade. |
| 11 | Delete Student | Removes the student record. Grades already stored on courses are left as they are. |
| 12 | Delete Course | Removes the course record, including its grades. |
| 13 | Save and Exit | Writes `data/database.txt` and `data/backup.txt`, then exits. |

Several prompts ask "add it?" or "do you want to record more?" and accept `1` to continue or `2` to go back to the main menu.

## GPA

For each course the student is enrolled in, the stored grade (0-100) becomes grade points:

```
points = grade / 100 * 4.0
GPA    = sum(points * credit_hours) / sum(credit_hours)
```

Courses without a recorded grade contribute 0 points but still count their credit hours. If the student has no enrolled courses with credit hours, the program prints "No grades recorded yet".

## Data file format

`data/database.txt` is line-based, in this order:

```
<student count>
  per student:
    <student id>
    <student name>
    <year>
    <enrolled course count>
    <course id>            (repeated)
<course count>
  per course:
    <course id>
    <course title>
    <credit hours>
    <number of grades>
    <student id> <grade>   (repeated, on one line, space separated)
```

Names are read with `getline`, so they can contain spaces. IDs must not contain spaces. The same data is written to `data/backup.txt` on every save.

`data/sample/sample_database.txt` is a ready example in this format (4 students, 6 courses). Copy it to `data/database.txt` to start from demo data.

## Known limits

- Data is written only on Save and Exit (option 13). Closing the terminal loses the session.
- Deleting a student does not remove their grades from the courses they were enrolled in.
- Enrolling a student from the "Edit Student" menu (option 9) does not check that the course exists.
- The program must run from the repo root, because the data paths are relative.
