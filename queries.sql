-- Create the employees table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    title VARCHAR(100)
);

-- Create the FeedingTimes table
CREATE TABLE FeedingTimes (
    feeding_time VARCHAR(50) PRIMARY KEY
);

-- Create the Animals table
CREATE TABLE Animals (
    animal_id INT PRIMARY KEY,
    name VARCHAR(255),
    species VARCHAR(255),
    feeding_time VARCHAR(50),
    employee_id INT,
    FOREIGN KEY (employee_id) REFERENCES Employees(employee_id),
    FOREIGN KEY (feeding_time) REFERENCES FeedingTimes(feeding_time)
);

-- add data to Employees table
INSERT INTO Employees (employee_id, first_name, last_name, title)
VALUES
    (1, 'Carlos', 'Olson', 'Zookeeper'),
    (2, 'Rosa', 'Gonzalez', 'Zookeeper'),
    (3, 'Andi', 'Hassan', 'Zookeeper'),
    (4, 'Danielle', 'Polynsky', 'Zookeeper'),
    (5, 'Jada', 'Washington', 'Zoo Director');

-- add data to FeedingTimes table
INSERT INTO FeedingTimes (feeding_time)
VALUES
    ('8:00 AM'),
    ('10:00 AM'),
    ('1:00 PM'),
    ('3:00 PM');

-- add data to Animals table
INSERT INTO Animals (animal_id, name, species, feeding_time, employee_id)
VALUES
    (1, 'Leo', 'Lion', '10:00 AM', 1),
    (2, 'Alice', 'Gorilla', '1:00 PM', 2),
    (3, 'Goofy', 'Giraffe', '3:00 PM', 3),
    (4, 'Penny', 'Penguin', '10:00 AM', 4),
    (5, 'Pinky', 'Flamingo', '1:00 PM', 1),
    (6, 'Goofy', 'Giraffe', '3:00 PM', 1),
    (7, 'Leanora', 'Lion', '10:00 AM', 1),
    (8, 'Tibbs', 'Tiger', '10:00 AM', 3),
    (9, 'Lemmy', 'Lemur', '1:00 PM', 4);

-- select data from tables
SELECT
    E.first_name AS ZooKeeperName,
    A.name AS AnimalName,
    A.species AS AnimalSpecies,
    FT.feeding_time AS FeedingTime
FROM
    Animals AS A
JOIN
    Employees AS E ON A.employee_id = E.employee_id
JOIN
    FeedingTimes AS FT ON A.feeding_time = FT.feeding_time
ORDER BY ZooKeeperName, FeedingTime