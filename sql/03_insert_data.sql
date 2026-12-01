INSERT INTO students VALUES
(1, 'John Smith', 'john@example.com', 'Computer Science'),
(2, 'Emily Johnson', 'emily@example.com', 'Information Technology'),
(3, 'Michael Brown', 'michael@example.com', 'Engineering'),
(4, 'Sarah Davis', 'sarah@example.com', 'Computer Science'),
(5, 'David Wilson', 'david@example.com', 'Business');

INSERT INTO courses VALUES
(101, 'Database Administration', 3),
(102, 'Software Engineering', 3),
(103, 'Computer Networks', 3),
(104, 'Data Structures', 4);

INSERT INTO enrollments VALUES
(1, 1, 101, 'A'),
(2, 1, 102, 'B'),
(3, 2, 101, 'B'),
(4, 3, 103, 'A'),
(5, 4, 104, 'C'),
(6, 5, 102, 'B'),
(7, 4, 101, 'A');
