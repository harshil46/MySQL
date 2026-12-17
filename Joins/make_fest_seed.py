import random
from datetime import date, timedelta

random.seed(42)

FIRST = [
    "Aarav", "Vivaan", "Aditya", "Arjun", "Sai", "Reyansh", "Krish", "Ishaan",
    "Ananya", "Diya", "Isha", "Kavya", "Meera", "Priya", "Riya", "Saanvi",
    "Neha", "Pooja", "Rohan", "Sneha", "Tanvi", "Varun", "Yash", "Zoya"
]

LAST = [
    "Patil", "Kulkarni", "Deshmukh", "Jadhav", "Shinde", "More", "Pawar",
    "Joshi", "Sharma", "Mehta", "Iyer", "Nair", "Reddy", "Gupta", "Kadam"
]

BRANCHES = ["CSE", "ECE", "ME", "CE", "EEE", "IT"]

EVENTS = [
    (1, "Hackathon", 300, "Hall A"),
    (2, "Robo Wars", 500, "Hall B"),
    (3, "Quiz Bowl", 100, "Hall C"),
    (4, "Dance Battle", 200, "Main Auditorium"),
    (5, "Battle of Bands", 400, "Open Stage"),
    (6, "Photography Contest", 150, "Hall D"),
    (7, "Treasure Hunt", 100, "Campus Ground"),
    (8, "Gaming Arena", 250, "Hall E"),
]


def q(value):
    return "'" + str(value).replace("'", "''") + "'"

names = set()
students = []

for sid in range(1, 61):
    while True:
        name = f"{random.choice(FIRST)} {random.choice(LAST)}"

        if name not in names:
            names.add(name)
            break

    students.append([
        sid,
        name,
        random.choice(BRANCHES),
        random.randint(1, 4),
        None
    ])

for sid in random.sample(range(2, 61), 25):
    students[sid - 1][4] = random.randint(1, sid - 1)

pairs = random.sample(
    [(s, e) for s in range(1, 51) for e in range(1, 7)],
    200
)

start = date(2026, 12, 1)
regs = []

for i, (student_id, event_id) in enumerate(pairs, 1):
    reg_date = start + timedelta(days=random.randint(0, 14))

    regs.append((
        i,
        student_id,
        event_id,
        reg_date
    ))

out = []

out.append("CREATE DATABASE IF NOT EXISTS fest_db;")
out.append("USE fest_db;")
out.append("")

out.append("SET FOREIGN_KEY_CHECKS = 0;")
out.append("DROP TABLE IF EXISTS registrations;")
out.append("DROP TABLE IF EXISTS events;")
out.append("DROP TABLE IF EXISTS students;")
out.append("SET FOREIGN_KEY_CHECKS = 1;")
out.append("")

out.append("""
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name VARCHAR(100) NOT NULL,
    branch VARCHAR(20) NOT NULL,
    year INTEGER NOT NULL,
    referred_by INTEGER,
    FOREIGN KEY (referred_by) REFERENCES students(student_id)
);
""")

out.append("""
CREATE TABLE events (
    event_id INTEGER PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    fee_inr INTEGER NOT NULL,
    hall VARCHAR(100) NOT NULL
);
""")

out.append("""
CREATE TABLE registrations (
    reg_id INTEGER PRIMARY KEY,
    student_id INTEGER NOT NULL,
    event_id INTEGER NOT NULL,
    reg_date DATE NOT NULL,
    UNIQUE (student_id, event_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (event_id) REFERENCES events(event_id)
);
""")

out.append("""
INSERT INTO students
(student_id, student_name, branch, year, referred_by)
VALUES
""")

student_values = []

for s in students:
    ref = "NULL" if s[4] is None else str(s[4])

    student_values.append(
        f"({s[0]}, {q(s[1])}, {q(s[2])}, {s[3]}, {ref})"
    )

out.append(",\n".join(student_values) + ";")
out.append("")

out.append("""
INSERT INTO events
(event_id, event_name, fee_inr, hall)
VALUES
""")

event_values = []

for e in EVENTS:
    event_values.append(
        f"({e[0]}, {q(e[1])}, {e[2]}, {q(e[3])})"
    )

out.append(",\n".join(event_values) + ";")
out.append("")

out.append("""
INSERT INTO registrations
(reg_id, student_id, event_id, reg_date)
VALUES
""")

registration_values = []

for r in regs:
    registration_values.append(
        f"({r[0]}, {r[1]}, {r[2]}, '{r[3].isoformat()}')"
    )

out.append(",\n".join(registration_values) + ";")
out.append("")

out.append("""
-- Verify generated row counts

SELECT COUNT(*) AS total_students FROM students;
SELECT COUNT(*) AS total_events FROM events;
SELECT COUNT(*) AS total_registrations FROM registrations;
""")

with open("fest_seed.sql", "w", encoding="utf-8") as f:
    f.write("\n".join(out))

print("fest_seed.sql created successfully!")
print("Students:", len(students))
print("Events:", len(EVENTS))
print("Registrations:", len(regs))
print("Referred students:", sum(1 for s in students if s[4] is not None))