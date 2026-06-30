-- EXISTS
-- Найти отделения, где есть палаты
SELECT D.Name
FROM Departments AS D
WHERE EXISTS
(SELECT * FROM Wards AS W WHERE W.DepartmentId = D.Id);

-- NOT EXISTS
-- Найти спонсоров, которые не делали пожертвований
SELECT S.Name
FROM Sponsors AS S
WHERE NOT EXISTS
(SELECT * FROM Donations AS D WHERE D.SponsorId = S.Id);

-- ANY
-- Найти врачей, которые проводили хотя бы одно обследование "МРТ"(его Id = 1)
SELECT Surname, Name
FROM Doctors
WHERE Id = ANY (SELECT DoctorId
               FROM DoctorsExaminations
			   WHERE ExaminationId = 1);


-- SOME
-- Найти обследования, которые проводились в палатах с количеством мест более 2 (SOME = ANY)
SELECT E.Name AS ExamName
FROM Examinations AS E
WHERE E.Id = SOME (SELECT DE.ExaminationId
                  FROM DoctorsExaminations DE
				  JOIN Wards AS W ON DE.WardId = W.Id
				  WHERE W.Places > 2);

-- ALL
-- Найти врачей, чья зарплата выше, чем у всех остальных врачей
SELECT Surname, Salary
FROM Doctors
WHERE Salary >= ALL (SELECT Salary FROM Doctors);

-- ANY/SOME, ALL
-- Найти средние суммы пожертвований, которые больше или равно хотя бы одной зарплате врача,
-- НО меньше или равны зарплатам врачей.
SELECT Amount
FROM Donations
WHERE Amount >= ANY (SELECT Salary FROM Doctors)
AND Amount <= ALL (SELECT Salary FROM Doctors);

-- UNION
-- Список всех помещений больницы (Отделения + Палаты)
SELECT Name + '(Отделение)' AS FacilityName, Building AS CodeOrPlaces
FROM Departments
UNION
SELECT Name + '(Палата)', Places
FROM Wards
ORDER BY FacilityName;

-- UNION ALL
-- Список всех названий
SELECT Name AS EntityName, 'Врач' AS Type FROM Doctors
UNION ALL
SELECT Name, 'Спонсор' FROM Sponsors;

-- INNER JOIN
-- Найдём фамилии врачей и время проведённых ими обследований.
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
INNER JOIN DoctorsExaminations AS DE
ON D.Id = DE.DoctorId;

-- LEFT JOIN
--Показывает ВСЕХ врачей. Если у врача нет обследований, во втором столбце будет NULL
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
LEFT JOIN DoctorsExaminations AS DE
ON D.Id = DE.DoctorId;

-- RIGHT JOIN
-- ВСЕ записи из журнала обследований и соответствующих врачей. Если нет врача, у какого-то обследования- будет NULL
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
RIGHT JOIN DoctorsExaminations AS DE
ON D.Id = DE.DoctorId;

-- LEFT + RIGHT
-- Мы берем всех врачей (LEFT) и добавляем к ним все обследования без врачей (RIGHT), убирая дубликаты через UNION.
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
LEFT JOIN DoctorsExaminations AS DE ON D.Id = DE.DoctorId
UNION
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
RIGHT JOIN DoctorsExaminations AS DE ON D.Id = DE.DoctorId;

-- FULL JOIN
-- Показывает всех врачей И все записи из журнала. Будет NULL , если какая-то графа не найдет связи.
SELECT D.Surname, DE.StartTime
FROM Doctors AS D
FULL JOIN DoctorsExaminations AS DE
ON D.Id = DE.DoctorId;