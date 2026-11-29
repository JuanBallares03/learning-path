-- Relación uno a uno(1:1)
CREATE TABLE dni(
dni_id INT AUTO_INCREMENT PRIMARY KEY,
dni_number INT NOT NULL,
user_id INT,
UNIQUE(dni_number),
UNIQUE(user_id),
FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- Relacíon uno a muchos(1:N)
CREATE TABLE companies(
company_id INT AUTO_INCREMENT PRIMARY KEY,
name_company VARCHAR(100) NOT NULL
);

ALTER TABLE users
ADD CONSTRAINT fk_companies
FOREIGN KEY (company_id) REFERENCES companies(company_id);

-- Relación muchos a muchos(N:M)
CREATE TABLE languages(
languages_id INT AUTO_INCREMENT PRIMARY KEY,
name_language VARCHAR(100) NOT NULL
);

CREATE TABLE users_languages(
user_language INT AUTO_INCREMENT PRIMARY KEY,
user_id INT,
language_id INT,
FOREIGN KEY(user_id) REFERENCES users(user_id),
FOREIGN KEY(language_id) REFERENCES languages(language_id),
UNIQUE(user_id,language_id)
);


-- Inserts
INSERT INTO dni (dni_number,user_id) VALUES (103013913,1);
INSERT INTO dni (dni_number) VALUES (2103031133);
INSERT INTO companies (name_company) VALUES ('Microsoft');
INSERT INTO companies (company_id) VALUES (5);
INSERT INTO users_languages (user_id,language_id) VALUES (1,5);
UPDATE users SET company_id=2 WHERE user_id =6;

