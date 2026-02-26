-- One-to-one relationships
CREATE TABLE users (
	user_id SERIAL PRIMARY KEY,
	user_name VARCHAR(50) UNIQUE NOT NULL,
	email VARCHAR(100) UNIQUE NOT NULL,
	created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
	profile_id SERIAL PRIMARY KEY,
	user_id INTEGER UNIQUE NOT NULL,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	bio TEXT,
	profile_picture_url VARCHAR(255),
	FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);


-- Alternative approach - sharing the same primary key:
CREATE TABLE user_profiles (
	user_id INTEGER UNIQUE NOT NULL,
	first_name VARCHAR(50),
	last_name VARCHAR(50),
	bio TEXT,
	profile_picture_url VARCHAR(255),
	FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

-- Example usage:

INSERT INTO users (username, email) VALUES
	('johndoe', 'john@example.com');
	
-- Insert corresponding profile (one-to-one)
INSERT INTO user profiles (user id, first_name, last_name, bio) VALUES
	(1, 'John', 'Doe', 'Software developer passionate about databases');
	
-- This would fail due to UNIQUE constraint
INSERT INTO user profiles (user id, first name, last name) VALUES
	( 1, 'Jane', 'Smith'); -- Error: duplicate key violates unique constraint