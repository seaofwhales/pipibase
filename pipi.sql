USE master
DROP DATABASE vefu57_lz3
CREATE DATABASE vefu57_lz3
USE vefu57_lz3

-- Таблица дисциплин
CREATE TABLE subj (
	id INT PRIMARY KEY IDENTITY(1,1),
	subj NVARCHAR(50) UNIQUE NOT NULL,
	[hours] INT NOT NULL
)

-- Таблица преподавателей
CREATE TABLE teach (
	id INT PRIMARY KEY IDENTITY(1,1),
	last_name NVARCHAR(30) NOT NULL,
	f_name NVARCHAR(30) NOT NULL,
	s_name NVARCHAR(30),
	br_date Date NOT NULL,
	start_work_date DATE NOT NULL
)

-- Таблица фаультетов
CREATE TABLE faculty (
	id INT PRIMARY KEY IDENTITY(1,1),
	faculty_name NVARCHAR(70) UNIQUE NOT NULL,
)

-- Таблица форм обучения
CREATE TABLE form (
	id INT PRIMARY KEY IDENTITY(1,1),
	form_name NVARCHAR(30) UNIQUE NOT NULL,
)

-- Таблица учебных планов (часы по курсам)
CREATE TABLE [hours] (
	id INT PRIMARY KEY IDENTITY(1,1),
	course INT NOT NULL,
	faculty_id INT,
	form_id INT NOT NULL,
	all_h INT NOT NULL,
	inclass_h INT NOT NULL,

	FOREIGN KEY (faculty_id) REFERENCES faculty(id),
	FOREIGN KEY (form_id) REFERENCES form(id),
)

-- Связь преподавателей 
CREATE TABLE work (
	teach_id INT,
	subj_id INT,
	hours_id INT,

	PRIMARY KEY (teach_id, subj_id, hours_id),
	FOREIGN KEY (teach_id) REFERENCES teach(id),
	FOREIGN KEY (subj_id) REFERENCES subj(id),
	FOREIGN KEY (hours_id) REFERENCES [hours](id),
)

-- Таблица студентов
CREATE TABLE stud (
	id INT PRIMARY KEY IDENTITY(1,1),
	last_name NVARCHAR(30) NOT NULL,
	f_name NVARCHAR(30) NOT NULL,
	s_name NVARCHAR(30),
	br_date Date NOT NULL,
	in_date DATE NOT NULL,
	exm FLOAT NOT NULL
)

-- Учебный процесс 
CREATE TABLE process (
	stud_id INT,
	hours_id INT,
	
	PRIMARY KEY (stud_id, hours_id),
	FOREIGN KEY (stud_id) REFERENCES stud(id),
	FOREIGN KEY (hours_id) REFERENCES [hours](id)
)

-- 1. Факультеты 
INSERT INTO faculty (faculty_name) VALUES (N'ФПК'), (N'ФПМ');

-- 2. Формы обучения
INSERT INTO form (form_name) VALUES (N'Очная'), (N'Заочная');

-- 3. Предметы 
INSERT INTO subj (subj, [hours]) VALUES 
(N'Высшая математика', 128),
(N'Программирование', 160),
(N'Психология', 80),
(N'История', 60),
(N'Базы данных', 112);

-- 4. Преподы
INSERT INTO teach (last_name, f_name, s_name, br_date, start_work_date) VALUES 
(N'Морозов', N'Андрей', N'Викторович', '1978-08-22', '2001-09-01'),
(N'Джонсон', N'Майкл', NULL, '1982-03-15', '2012-02-20'),
(N'Соколова', N'Елена', N'Дмитриевна', '1985-12-05', '2014-01-15'),
(N'Чен', N'Вэй', NULL, '1975-06-18', '1998-09-01');

-- 5. Учебные планы 
INSERT INTO [hours] (course, faculty_id, form_id, all_h, inclass_h) VALUES 
(1, 2, 1, 128, 64),   -- ФПМ, очка, 1 курс
(1, 1, 1, 128, 64),   -- ФПК, очка, 1 курс
(2, 2, 1, 160, 88),   -- ФПМ, очка, 2 курс
(3, 1, 2, 112, 24),   -- ФПК, заочка, 3 курс
(2, 1, 1, 150, 80);   -- ФПК, очка, 2 курс

-- 6. Распределение нагрузки 
INSERT INTO work (teach_id, subj_id, hours_id) VALUES 
(1, 1, 1), (1, 1, 2),
(2, 2, 4), (3, 3, 3), (4, 5, 5);

-- 7. Студенты 
INSERT INTO stud (last_name, f_name, s_name, br_date, in_date, exm) VALUES 
(N'Петрова', N'Светлана', N'Алексеевна', '1976-03-12', '2014-09-01', 5.2),
(N'Гарсия', N'Карлос', NULL, '1994-12-01', '2015-09-01', 8.3),
(N'Смирнов', N'Алексей', N'Иванович', '1982-05-18', '2016-09-01', 7.5),
(N'Козлов', N'Денис', N'Сергеевич', '1997-08-25', '2016-09-01', 4.3),
(N'Ван', N'Лин', NULL, '1999-02-14', '2018-09-01', 9.4),
(N'Николаев', N'Петр', N'Федорович', '1971-07-19', '2015-09-01', 8.2),
(N'Андреева', N'Мария', N'Владимировна', '1983-10-30', '2014-09-01', 9.8),
(N'Егоров', N'Илья', N'Романович', '2001-11-11', '2020-09-01', 5.9),
(N'Волков', N'Дмитрий', N'Андреевич', '1979-04-04', '2016-09-01', 7.8),
(N'Ким', N'Сон', NULL, '1998-06-06', '2017-09-01', 9.1),
(N'Захаров', N'Олег', N'Борисович', '1980-09-17', '2015-09-01', 5.0),
(N'Михайлов', N'Антон', N'Викторович', '1969-12-29', '2014-09-01', 7.3),
(N'Емельянов', N'Максим', N'Анатольевич', '1995-01-15', '2014-09-01', 10.0),
(N'Сидоров', N'Павел', NULL, '1984-05-22', '2016-09-01', 4.1),
(N'Белова', N'Ирина', N'Евгеньевна', '1986-11-02', '2015-09-01', 8.2),
(N'Григорьев', N'Роман', N'Петрович', '2000-07-07', '2019-09-01', 6.8),
(N'Алексеев', N'Сергей', N'Валерьевич', '1973-08-08', '2015-09-01', 7.9),
(N'Денисов', N'Владимир', NULL, '1981-03-25', '2014-09-01', 5.7),
(N'Тимофеев', N'Евгений', N'Юрьевич', '1996-10-19', '2015-09-01', 9.3),
(N'Фомина', N'Анжелика', N'Олеговна', '1979-01-28', '2016-09-01', 7.6);

-- 8. Учебный процесс 
INSERT INTO process (stud_id, hours_id)
SELECT id, 1 FROM stud WHERE last_name IN (N'Петрова', N'Емельянов', N'Алексеев', N'Тимофеев');

INSERT INTO process (stud_id, hours_id)
SELECT id, 2 FROM stud WHERE last_name IN (N'Смирнов', N'Волков', N'Сидоров', N'Денисов', N'Фомина');

INSERT INTO process (stud_id, hours_id)
SELECT id, 3 FROM stud WHERE last_name IN (N'Козлов', N'Егоров', N'Захаров', N'Михайлов', N'Григорьев');

INSERT INTO process (stud_id, hours_id)
SELECT id, 4 FROM stud WHERE last_name IN (N'Андреева', N'Ким', N'Белова', N'Николаев');

INSERT INTO process (stud_id, hours_id)
SELECT id, 1 FROM stud WHERE last_name IN (N'Гарсия', N'Ван');

-- Просмотр для проверки
SELECT * FROM faculty
SELECT * FROM stud
SELECT * FROM process
SELECT * FROM [hours]
SELECT * FROM form

--  вывод студентов с их учебными данными
SELECT stud.last_name, stud.f_name, stud.s_name, stud.br_date, stud.in_date, stud.exm, faculty.faculty_name, [hours].course, [hours].all_h, [hours].inclass_h, form.form_name FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id

--  Вывод нагрузки преподавателей
SELECT teach.last_name, teach.f_name, teach.s_name, faculty.faculty_name, subj.subj, subj.[hours] FROM work
	JOIN teach ON teach.id = work.teach_id
	JOIN subj ON subj.id = work.subj_id
	JOIN [hours] ON [hours].id = work.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id

-- ==========  SELECT  ==========

--1) Средний балл заочников
SELECT AVG(exm) FROM stud 
	WHERE id IN (
		SELECT stud_id FROM process 
			WHERE hours_id IN (
			SELECT id FROM [hours] WHERE form_id=2
			)
		)

--2) Максимальный балл по факультетам
SELECT faculty.faculty_name, MAX(stud.exm) FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name

--3) Факультеты со средним баллом > 7
SELECT faculty.faculty_name, AVG(stud.exm) FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name
	HAVING AVG(stud.exm) > 7

--4) Группы со средним баллом выше 7.5
SELECT [hours].course, faculty.faculty_name, form.form_name, AVG(stud.exm) as avg_ball FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	GROUP BY [hours].course, faculty.faculty_name, form.form_name
	HAVING AVG(stud.exm) > 7.5

--5) Минимальный балл по курсам и факультетам
SELECT [hours].course, faculty.faculty_name, MIN(stud.exm) as min_ball FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY [hours].course, faculty.faculty_name

--6) Факультеты и формы минимальный балл > 6
SELECT faculty.faculty_name, form.form_name, MIN(stud.exm) as min_ball FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	GROUP BY faculty.faculty_name, form.form_name
	HAVING MIN(stud.exm) > 6

--7) Самостоятельные часы для ФПК, 3 курс, заочка
SELECT [hours].all_h - [hours].inclass_h FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE faculty.faculty_name = 'ФПК' AND [hours].course = 3 AND form.form_name = 'Заочная'

--8) Самостоятельных часов > 150
SELECT faculty.faculty_name, [hours].course, form.form_name FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE [hours].all_h - [hours].inclass_h > 150
	GROUP BY faculty.faculty_name, [hours].course, form.form_name

--9) Количество предметов у каждого препода
SELECT teach.last_name, COUNT(work.subj_id) FROM work
	JOIN teach ON teach.id = work.teach_id
	JOIN subj ON subj.id = work.subj_id
	GROUP BY teach.last_name

--10) Количество преподавателей по факультетам
SELECT faculty.faculty_name, COUNT(teach.id) FROM work
	JOIN teach ON teach.id = work.teach_id
	JOIN [hours] ON [hours].id = work.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name

--11) Максимум часов по предметам
SELECT subj.subj, MAX(subj.[hours]) FROM subj
	GROUP BY subj.subj

--12) Преподаватели, ведущие более 1 предмета
SELECT teach.last_name FROM work
	JOIN teach ON teach.id = work.teach_id
	JOIN subj ON subj.id = work.subj_id
	GROUP BY teach.last_name
	HAVING COUNT(subj.subj) > 1

--13) Сумма часов 
SELECT [hours].course, faculty.faculty_name, SUM(subj.[hours]) FROM process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN work ON work.[hours_id] = [hours].id
	JOIN subj ON subj.id = work.subj_id
	GROUP BY [hours].course, faculty.faculty_name

--14) Количество предметов на 2 курсе по факультетам (по убыв)
SELECT COUNT(subj.subj), faculty.faculty_name FROM [hours]
	JOIN work ON work.hours_id = [hours].id
	JOIN subj ON subj.id = work.subj_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	WHERE [hours].course = 2
	GROUP BY faculty.faculty_name
	ORDER BY faculty.faculty_name DESC

--15) Количество предметов у преподавателей без отчества по факультетам
SELECT COUNT(subj.subj), faculty.faculty_name FROM work
	JOIN subj ON subj.id = work.subj_id
	JOIN teach ON teach.id = work.teach_id
	JOIN [hours] ON [hours].id = work.hours_id
	JOIN faculty ON faculty.id = work.hours_id
	WHERE teach.s_name IS NULL
	GROUP BY faculty.faculty_name

-- ==========  JOIN  ==========

--1) Курсы со студ младше 37 лет
SELECT faculty.faculty_name, [hours].course FROM [hours]
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE DATEDIFF(YEAR, stud.br_date, GETDATE()) <= 37
	GROUP BY faculty.faculty_name, [hours].course

--2) Количество студентов по факультетам
SELECT faculty.faculty_name, COUNT(stud.id) from process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name

--3) Количество сттудентов по формам
SELECT form.form_name, COUNT(stud.id) from process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN form ON form.id = [hours].form_id
	GROUP BY form.form_name

--4) Средний возраст студентов по факультетам
SELECT faculty.faculty_name, AVG(DATEDIFF(YEAR, stud.br_date, GETDATE())) from process
	JOIN stud ON stud.id = process.stud_id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name

--5) Студенты без отчества с их учебными данными
SELECT stud.in_date, faculty.faculty_name, [hours].course, form.form_name FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE stud.s_name IS NULL

--6) Факультет с максимумом студентов 2015 года
SELECT TOP (1) faculty.faculty_name, COUNT(stud.id) AS kolvo FROM [hours]
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE YEAR(stud.in_date) = 2015
	GROUP BY faculty.faculty_name
	ORDER BY kolvo DESC

--7) Студенты 2014 года 
SELECT faculty.faculty_name, form.form_name, COUNT(stud.id) FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE YEAR(stud.in_date) = 2014
	GROUP BY faculty.faculty_name, form.form_name

--8) Факультеты с заочной формой
SELECT faculty.faculty_name FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	WHERE form.form_name = 'Зоочная'
	GROUP BY faculty.faculty_name

--9) Уникальные тройки 
SELECT faculty.faculty_name, form.form_name, [hours].course FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	GROUP BY faculty.faculty_name, form.form_name, [hours].course
	
--10) Количество студентов по факультетам и формам
SELECT faculty.faculty_name, form.form_name, COUNT(stud.id) FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	GROUP BY faculty.faculty_name, form.form_name

--11) Студенты на 1 и 3 курсах
SELECT COUNT(stud.id), faculty.faculty_name, form.form_name, [hours].course FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE [hours].course = 1 OR [hours].course = 3
	GROUP BY faculty.faculty_name, form.form_name, [hours].course

--12) Студенты без отчества по факультетам и курсам
SELECT COUNT(stud.id), faculty.faculty_name, [hours].course FROM [hours]
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE stud.s_name IS NULL
	GROUP BY faculty.faculty_name, [hours].course

--13) Балл >= 7.5
SELECT COUNT(stud.id), faculty.faculty_name, [hours].course FROM [hours]
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE stud.exm >= 7.5
	GROUP BY faculty.faculty_name, [hours].course

--14) Студенты старше 45 лет
SELECT faculty.faculty_name, form.form_name, COUNT(stud.id) FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE DATEDIFF(YEAR, stud.br_date, GETDATE()) >= 45
	GROUP BY faculty.faculty_name, form.form_name

--15) Студенты младше 27 лет
SELECT faculty.faculty_name, form.form_name, [hours].course, COUNT(stud.id) FROM [hours]
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE DATEDIFF(YEAR, stud.br_date, GETDATE()) <= 27
	GROUP BY faculty.faculty_name, form.form_name, [hours].course

--16) Студенты на 'С' по фамилиям
SELECT faculty.faculty_name, COUNT(stud.id) FROM [hours]
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	WHERE stud.last_name LIKE N'С%'
	GROUP BY faculty.faculty_name, stud.last_name

-- ========== ПОДЗАПРОСЫ ==========

--1) Студенты с баллом >= 80% от максимума
SELECT stud.id FROM stud, (
	SELECT MAX(stud.exm) as max_ball FROM stud
	) AS t 
	WHERE stud.exm = t.max_ball * 0.8

--2) Студенты с максимальным баллом
SELECT stud.id FROM stud, (
	SELECT MAX(stud.exm) as max_ball FROM stud
	) AS t 
	WHERE stud.exm = t.max_ball

--3) Студенты с факультета, где больше всего студентов 
SELECT stud.last_name FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	WHERE faculty.faculty_name = (SELECT TOP 1 faculty.faculty_name FROM [hours]
										JOIN process ON process.hours_id = [hours].id
										JOIN faculty ON faculty.id = [hours].faculty_id
										GROUP BY faculty.faculty_name
										ORDER BY COUNT(*) DESC)

--4) Студенты с отчеством 
SELECT * FROM (
	SELECT stud.last_name, stud.s_name, form.form_name, [hours].course, faculty.faculty_name FROM [hours]
		JOIN process ON process.hours_id = [hours].id
		JOIN stud ON stud.id = process.stud_id
		JOIN form ON form.id = [hours].form_id
		JOIN faculty ON faculty.id = [hours].faculty_id
	) AS x
	WHERE x.s_name IS NOT NULL

--5) Однокурсники с Ботяновским (заменено на Петрову)
SELECT x.last_name FROM (
	SELECT stud.last_name, [hours].course, faculty.faculty_name FROM [hours]
		JOIN process ON process.hours_id = [hours].id
		JOIN stud ON stud.id = process.stud_id
		JOIN faculty ON faculty.id = [hours].faculty_id
	) AS x
	WHERE x.course = (SELECT [hours].course FROM [hours]
							JOIN process ON process.hours_id = [hours].id
							JOIN stud ON stud.id = process.stud_id
							WHERE stud.last_name = N'Петрова')
	AND x.faculty_name = (SELECT faculty.faculty_name FROM [hours]
							JOIN process ON process.hours_id = [hours].id
							JOIN stud ON stud.id = process.stud_id
							JOIN faculty ON faculty.id = [hours].faculty_id
							WHERE stud.last_name = N'Петрова')

--6) Студенты на тех же курсах, что Зайцева или Зингель (условно)
SELECT x.last_name, x.course FROM (
	SELECT stud.last_name, [hours].course, faculty.faculty_name FROM [hours]
		JOIN process ON process.hours_id = [hours].id
		JOIN stud ON stud.id = process.stud_id
		JOIN faculty ON faculty.id = [hours].faculty_id
	) AS x
	WHERE x.course IN (SELECT [hours].course FROM [hours]
							JOIN process ON process.hours_id = [hours].id
							JOIN stud ON stud.id = process.stud_id
							WHERE stud.last_name = N'Ким' OR stud.last_name = N'Сидоров')

--7) Студенты из групп, где >1 человека без отчества
SELECT stud.last_name, stud.s_name, form.form_name, [hours].course, faculty.faculty_name FROM [hours]
	JOIN process ON process.hours_id = [hours].id
	JOIN stud ON stud.id = process.stud_id
	JOIN form ON form.id = [hours].form_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	WHERE faculty.faculty_name IN (SELECT faculty.faculty_name
										FROM stud
										JOIN process ON process.stud_id = stud.id
										JOIN [hours] ON [hours].id = process.hours_id
										JOIN faculty ON faculty.id = [hours].faculty_id
										GROUP BY faculty.faculty_name
										HAVING SUM(CASE WHEN stud.s_name IS NULL THEN 1 ELSE 0 END) > 1)
	OR [hours].course IN (SELECT [hours].course
							FROM stud
							JOIN process ON process.stud_id = stud.id
							JOIN [hours] ON [hours].id = process.hours_id
							GROUP BY [hours].course
							HAVING SUM(CASE WHEN stud.s_name IS NULL THEN 1 ELSE 0 END) > 1)
	OR form.form_name IN (SELECT form.form_name
							FROM stud
							JOIN process ON process.stud_id = stud.id
							JOIN [hours] ON [hours].id = process.hours_id
							JOIN form ON form.id = [hours].form_id
							GROUP BY form.form_name
							HAVING SUM(CASE WHEN stud.s_name IS NULL THEN 1 ELSE 0 END) > 1)

--8) Студенты без отчестава с общей численностью их групп
SELECT stud.last_name, faculty.faculty_name, [hours].course, y.all_stud FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN (
		SELECT [hours].faculty_id, [hours].course, COUNT(process.stud_id) AS all_stud FROM [hours]
			JOIN process ON process.hours_id = [hours].id
			GROUP BY [hours].faculty_id, [hours].course
	) AS y ON y.faculty_id = faculty.id AND y.course = [hours].course
	WHERE stud.s_name IS NULL

-- ========== ПРОЦЕДУРЫ ==========

-- Процедура 1: подсчет студентов по факультету и форме
GO
CREATE PROCEDURE CountStudentsByFacultyForm 
	@fac_name NVARCHAR(70),
	@form_type NVARCHAR(30)
AS
BEGIN
	SELECT COUNT(stud.id), faculty.faculty_name, form.form_name FROM [hours]
		JOIN form ON form.id = [hours].form_id
		JOIN faculty ON faculty.id = [hours].faculty_id
		JOIN process ON process.hours_id = [hours].id
		JOIN stud ON stud.id = process.stud_id
		WHERE faculty.faculty_name = @fac_name AND form.form_name = @form_type
		GROUP BY faculty.faculty_name, form.form_name
END

EXEC CountStudentsByFacultyForm 'ФПК', 'Очная'

-- Процедура 2: сравнение предметов на факультетах
GO
CREATE PROCEDURE CompareSubjectsCount 
AS
BEGIN
	DECLARE @total_subj INT, @fpm_subj INT, @fpk_subj INT, @same_subj INT
	
	SELECT @total_subj = COUNT(subj.id) FROM [hours]
		JOIN faculty ON faculty.id = [hours].faculty_id
		JOIN work ON work.hours_id = [hours].id
		JOIN subj ON subj.id = work.subj_id

	SELECT @fpm_subj = COUNT(subj.id) FROM [hours]
		JOIN faculty ON faculty.id = [hours].faculty_id
		JOIN work ON work.hours_id = [hours].id
		JOIN subj ON subj.id = work.subj_id
		WHERE faculty.faculty_name = 'ФПМ'
	
	SELECT @fpk_subj = COUNT(subj.id) FROM [hours]
		JOIN faculty ON faculty.id = [hours].faculty_id
		JOIN work ON work.hours_id = [hours].id
		JOIN subj ON subj.id = work.subj_id
		WHERE faculty.faculty_name = 'ФПК'

	SELECT @same_subj = COUNT(DISTINCT subj.subj) FROM [hours] h1
		JOIN [hours] h2 ON h1.subj_id = h2.subj_id
		-- упрощенно: считаем пересечение по названиям предметов
		
	PRINT('На ФПК предметов: ' + CAST(@fpk_subj AS VARCHAR) + 
	      ', на ФПМ: ' + CAST(@fpm_subj AS VARCHAR) + 
		  ', всего уникальных: ' + CAST(@total_subj AS VARCHAR))
END

EXEC CompareSubjectsCount

-- Процедура 3: добавление нового студента
GO
CREATE PROCEDURE AddNewStudent 
	@fac_name NVARCHAR(70),
	@form_type NVARCHAR(30),
	@birth Date,
	@admission Date,
	@l_name NVARCHAR(30),
	@f_name NVARCHAR(30),
	@patronym NVARCHAR(30)
AS
BEGIN 
	INSERT INTO stud (last_name, f_name, s_name, br_date, in_date, exm) 
	VALUES (@l_name, @f_name, @patronym, @birth, @admission, 0.0)

	BEGIN TRY
		DECLARE @plan_id INT
		SELECT @plan_id = [hours].id FROM [hours]
			JOIN faculty ON faculty.id = [hours].faculty_id
			JOIN form ON form.id = [hours].form_id
			WHERE faculty.faculty_name = @fac_name AND form.form_name = @form_type AND course = 1
		INSERT INTO process (stud_id, hours_id) VALUES (SCOPE_IDENTITY(), @plan_id)
	END TRY
	BEGIN CATCH
		PRINT('Ошибка: не найден подходящий учебный план')
	END CATCH
END

EXEC AddNewStudent 'ФПК', 'Очная', '2000-01-01', '2016-01-01', 'Новвый', 'Студент', 'Иванович'

-- ========== ФУНКЦИИ ==========

-- Функция 1: определение гражданства
GO
CREATE FUNCTION GetCitizenship (@middle_name NVARCHAR(30))
	RETURNS NVARCHAR(20)
AS
BEGIN
	IF (@middle_name IS NULL)
		RETURN 'иностранец'
	RETURN 'гражданин РБ'
END
GO

SELECT dbo.GetCitizenship(NULL)

-- Функция 2: таблица с суммой часов преподавателей
GO
CREATE FUNCTION GetTotalHoursByTeacher ()
	RETURNS TABLE
AS
RETURN (SELECT teach.last_name, SUM(subj.[hours]) as total_hours FROM work
			JOIN teach ON teach.id = work.teach_id
			JOIN subj ON subj.id = work.subj_id
			GROUP BY teach.last_name
		)
GO

SELECT * FROM dbo.GetTotalHoursByTeacher()

========== VIEW ==========

CREATE VIEW StudentsView_FPK
AS
SELECT stud.last_name, stud.f_name, stud.s_name, [hours].course, form.form_name FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE faculty.faculty_name = 'ФПК'
GO

CREATE VIEW ExtramuralHoursView
AS
SELECT faculty.faculty_name, [hours].course, [hours].all_h FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE form.form_name = 'Заочная'
	GROUP BY faculty.faculty_name, [hours].course, [hours].all_h
GO

CREATE VIEW HighAchieversView
AS
SELECT faculty.faculty_name, [hours].course, form.form_name, COUNT(stud.id) AS cnt FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE stud.exm > 8
	GROUP BY faculty.faculty_name, [hours].course, form.form_name
GO

CREATE VIEW LowAchieversView
AS
SELECT stud.last_name, stud.exm FROM stud
	JOIN process ON process.stud_id = stud.id
	JOIN [hours] ON [hours].id = process.hours_id
	JOIN faculty ON faculty.id = [hours].faculty_id
	JOIN form ON form.id = [hours].form_id
	WHERE stud.exm < 6 AND stud.exm != 0
	GROUP BY stud.last_name, stud.exm
GO

-- Все представления только для чтения 

-- ========== UNION ==========

--1) Бонусы преподавателям за часы
SELECT teach.last_name, SUM(subj.hours) AS total_hours, '20%' AS bonus FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN subj ON work.subj_id = subj.id
	GROUP BY teach.last_name
	HAVING SUM(subj.hours) >= 450
UNION ALL
SELECT teach.last_name, SUM(subj.hours), '10%' FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN subj ON work.subj_id = subj.id
	GROUP BY teach.last_name
	HAVING SUM(subj.hours) BETWEEN 300 AND 449
UNION ALL
SELECT teach.last_name, SUM(subj.hours), '0%' FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN subj ON work.subj_id = subj.id
	GROUP BY teach.last_name
	HAVING SUM(subj.hours) < 300
	ORDER BY teach.last_name

--2) Объединение студентов и преподавателей с гражданством
SELECT stud.last_name, 'student', (CASE WHEN stud.s_name IS NOT NULL THEN 'РБ' ELSE 'иностранец' END) FROM stud
	GROUP BY stud.last_name, stud.s_name
UNION ALL
SELECT teach.last_name, 'teacher', (CASE WHEN teach.s_name IS NOT NULL THEN 'РБ' ELSE 'иностранец' END) FROM teach
	GROUP BY teach.last_name, teach.s_name

--3) Преподаватели на любом из факультетов
SELECT teach.last_name FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN [hours] ON work.hours_id = [hours].id
	JOIN faculty ON [hours].faculty_id = faculty.id
	WHERE faculty.faculty_name = 'ФПК'
UNION
SELECT teach.last_name FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN [hours] ON work.hours_id = [hours].id
	JOIN faculty ON [hours].faculty_id = faculty.id
	WHERE faculty.faculty_name = 'ФПМ'

--4) Преподаватели только на ФПК (не на ФПМ)
SELECT teach.last_name FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN [hours] ON work.hours_id = [hours].id
	JOIN faculty ON [hours].faculty_id = faculty.id
	WHERE faculty.faculty_name = 'ФПК'
EXCEPT
SELECT teach.last_name FROM teach
	JOIN work ON teach.id = work.teach_id
	JOIN [hours] ON work.hours_id = [hours].id
	JOIN faculty ON [hours].faculty_id = faculty.id
	WHERE faculty.faculty_name = 'ФПМ'

--5) Общая статистика по людям
SELECT 'Студентовв', COUNT(stud.id) FROM stud
UNION ALL
SELECT 'Преподавателей', COUNT(teach.id) FROM teach
UNION ALL
SELECT 'Всего', (SELECT COUNT(stud.id) FROM stud) + (SELECT COUNT(teach.id) FROM teach)
