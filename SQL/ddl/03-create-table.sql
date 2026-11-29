-- TYPES
CREATE TABLE persons(
	id INT,
    first_name VARCHAR(50),
    age INT,
    email VARCHAR(100),
    created DATE
); 

-- NOT NULL
CREATE TABLE persons2(
	id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATE
); 

-- UNIQUE
CREATE TABLE persons3(
	id INT NOT NULL ,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATETIME,
    UNIQUE(id)
);

-- PRIMARY KEY
CREATE TABLE persons4(
	id INT NOT NULL ,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATETIME,
    UNIQUE(id),
    PRIMARY KEY(id)
);

-- CHECK
CREATE TABLE persons5(
	id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATETIME,
    UNIQUE(id),
	PRIMARY KEY(id),
    CHECK (age>=18)
);

-- DEFAULT
CREATE TABLE persons6(
	id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATETIME DEFAULT CURRENT_TIMESTAMP(),
    UNIQUE(id),
	PRIMARY KEY(id),
    CHECK (age>=18)
);

-- AUTO_INCREMENT
CREATE TABLE persons7(
	id INT NOT NULL AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100),
    created DATETIME DEFAULT CURRENT_TIMESTAMP(),
    UNIQUE(id),
	PRIMARY KEY(id),
    CHECK (age>=18)
);