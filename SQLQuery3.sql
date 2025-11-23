-- Create Database
CREATE DATABASE MovieDB;
GO

USE MovieDB;
GO

-- Create Schema
CREATE SCHEMA film;
GO

----------------------------------------------------------
-- actor
----------------------------------------------------------
CREATE TABLE film.actor (
    act_id INT PRIMARY KEY,
    act_fname CHAR(20) NOT NULL,
    act_lname CHAR(20) NOT NULL,
    act_gender CHAR(1) CHECK (act_gender IN ('M','F'))
);

----------------------------------------------------------
-- director
----------------------------------------------------------
CREATE TABLE film.director (
    dir_id INT PRIMARY KEY,
    dir_fname CHAR(20) NOT NULL,
    dir_lname CHAR(20) NOT NULL
);

----------------------------------------------------------
-- movie
----------------------------------------------------------
CREATE TABLE film.movie (
    mov_id INT PRIMARY KEY,
    mov_title CHAR(50) NOT NULL,
    mov_year INT CHECK (mov_year >= 1900),
    mov_time INT,
    mov_lang CHAR(50),
    mov_dt_rel DATE,
    mov_rel_country CHAR(5)
);

----------------------------------------------------------
-- movie_cast
----------------------------------------------------------
CREATE TABLE film.movie_cast (
    act_id INT,
    mov_id INT,
    role CHAR(30),

    PRIMARY KEY (act_id, mov_id),

    FOREIGN KEY (act_id) REFERENCES film.actor(act_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (mov_id) REFERENCES film.movie(mov_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

----------------------------------------------------------
-- genres
----------------------------------------------------------
CREATE TABLE film.genres (
    gen_id INT PRIMARY KEY,
    gen_title CHAR(20) NOT NULL
);

----------------------------------------------------------
-- movie_genres
----------------------------------------------------------
CREATE TABLE film.movie_genres (
    mov_id INT,
    gen_id INT,

    PRIMARY KEY (mov_id, gen_id),

    FOREIGN KEY (mov_id) REFERENCES film.movie(mov_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (gen_id) REFERENCES film.genres(gen_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

----------------------------------------------------------
-- reviewer
----------------------------------------------------------
CREATE TABLE film.reviewer (
    rev_id INT PRIMARY KEY,
    rev_name CHAR(30)
);

----------------------------------------------------------
-- rating
----------------------------------------------------------
CREATE TABLE film.rating (
    mov_id INT,
    rev_id INT,
    rev_stars INT CHECK (rev_stars BETWEEN 1 AND 10),
    num_o_ratings INT,

    PRIMARY KEY (mov_id, rev_id),

    FOREIGN KEY (mov_id) REFERENCES film.movie(mov_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (rev_id) REFERENCES film.reviewer(rev_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);

----------------------------------------------------------
-- movie_direction
----------------------------------------------------------
CREATE TABLE film.movie_direction (
    dir_id INT,
    mov_id INT,

    PRIMARY KEY (dir_id, mov_id),

    FOREIGN KEY (dir_id) REFERENCES film.director(dir_id)
        ON DELETE CASCADE ON UPDATE CASCADE,

    FOREIGN KEY (mov_id) REFERENCES film.movie(mov_id)
        ON DELETE CASCADE ON UPDATE CASCADE
);
