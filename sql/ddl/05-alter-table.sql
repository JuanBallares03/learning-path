-- ADD
ALTER TABLE persons8
ADD last_name VARCHAR(150); 

-- RENAME COLUMN
ALTER TABLE languages
RENAME COLUMN languages_id TO language_id;

-- MODIFY COLUMN
ALTER TABLE persons8
MODIFY COLUMN descriptions VARCHAR(250);

-- DROP COLUMN
ALTER TABLE persons8
DROP COLUMN descriptions;

