-- SQL script to create the database
create database library;

-- Use the created database
use library;

-- Create the books table
create table books(
	book_id int auto_increment primary key,
    isbn varchar(15) unique not null,
    title varchar(100) not null,
    publication_year year
)

-- Create the authors table
create table authors(
	author_id int auto_increment primary key,
    first_name varchar(50),
    last_name varchar(50)
)

-- Create the book_authors junction table
create table book_authors(
    book_id int,
    author_id int,
    primary key(book_id, author_id),
    foreign key(book_id) references books(book_id) on delete cascade,
    foreign key(author_id) references authors(author_id) on delete cascade
)

-- Create the members table
create table members(
    member_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) unique not null,
    phone varchar(15),
    join_date date not null default current_date,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
)

-- Create the loans table
create table loans(
    loan_id int auto_increment primary key,
    book_id int,
    member_id int,
    loan_date date not null,
    due_date date not null,
    return_date date,
    status enum('on_loan', 'returned', 'overdue') default 'on_loan',
    foreign key(book_id) references books(book_id) on delete cascade,
    foreign key(member_id) references members(member_id) on delete cascade
    constraint chk_due_date check (due_date >= loan_date)
)

-- Create the categories table
create table categories(
    category_id int auto_increment primary key,
    name varchar(50) unique not null
)

-- Create the book_categories junction table
create table book_categories(
    book_id int,
    category_id int,
    primary key(book_id, category_id),
    foreign key(book_id) references books(book_id) on delete cascade,
    foreign key(category_id) references categories(category_id) on delete cascade
)

-- Create the book copies table
create table book_copies(
    copy_id int auto_increment primary key,
    book_id int,
    acquisition_date date not null,
    state enum('new', 'good', 'fair', 'poor') default 'new',
    situation ENUM('Available', 'Loaned', 'Lost', 'Under Maintenance') NOT NULL DEFAULT 'Available',
    foreign key(book_id) references books(book_id) on delete cascade
)

-- Create the reservations table
create table reservations(
    reservation_id int auto_increment primary key,
    book_id int,
    member_id int,
    reservation_date date not null,
    status enum('active', 'fulfilled', 'cancelled') default 'active',
    foreign key(book_id) references books(book_id) on delete cascade,
    foreign key(member_id) references members(member_id) on delete cascade
)

-- Create the fines table
create table fines(
    fine_id int auto_increment primary key,
    loan_id int not null,
    member_id int not null,
    amount decimal(10,2) not null,
    issue_date date not null,
    paid boolean default false,
    foreign key(member_id) references members(member_id) on delete cascade,
    foreign key(loan_id) references loans(loan_id) on delete cascade
)

-- Create the librarians table
create table librarians(
    librarian_id int auto_increment primary key,
    first_name varchar(50) not null,
    last_name varchar(50) not null,
    email varchar(100) unique not null,
    phone varchar(15),
    hire_date date not null
)

-- Create the reviews table
create table reviews(
    review_id int auto_increment primary key,
    book_id int,
    member_id int,
    rating int check(rating >= 1 and rating <= 5),
    review_text text,
    review_date date not null,
    foreign key(book_id) references books(book_id) on delete cascade,
    foreign key(member_id) references members(member_id) on delete cascade
)

/* Insert sample data into the tables */

-- Insert sample authors
INSERT INTO authors (first_name, last_name) VALUES
('J.K.', 'Rowling'),
('George R.R.', 'Martin'),
('J.R.R.', 'Tolkien'),
('Agatha', 'Christie'),
('Stephen', 'King'),
('Harper', 'Lee'),
('Jane', 'Austen'),
('Ernest', 'Hemingway'),
('Gabriel', 'García Márquez'),
('Margaret', 'Atwood');

-- Insert sample books
INSERT INTO books (isbn, title, publication_year) VALUES
('978-0439708180', 'Harry Potter and the Sorcerer''s Stone', 1997),
('978-0553103540', 'A Game of Thrones', 1996),
('978-0547928227', 'The Hobbit', 1937),
('978-0061120084', 'To Kill a Mockingbird', 1960),
('978-0451524935', '1984', 1949),
('978-0679783268', 'Pride and Prejudice(Remastered)', 1997),
('978-0684801469', 'The Old Man and the Sea', 1952),
('978-0141182636', 'One Hundred Years of Solitude', 1967),
('978-0385490818', 'The Handmaid''s Tale', 1985),
('978-0007117116', 'Murder on the Orient Express', 1934);

-- Insert into books_authors junction table
INSERT INTO book_authors (book_id, author_id) VALUES
(1, 1),  -- Harry Potter by J.K. Rowling
(2, 2),  -- Game of Thrones by George R.R. Martin
(3, 3),  -- The Hobbit by J.R.R. Tolkien
(4, 6),  -- To Kill a Mockingbird by Harper Lee
(5, 3),  -- 1984 by George Orwell (Note: Not in our authors, would need addition)
(6, 7),  -- Pride and Prejudice by Jane Austen
(7, 8),  -- The Old Man and the Sea by Ernest Hemingway
(8, 9),  -- One Hundred Years of Solitude by Gabriel García Márquez
(9, 10), -- The Handmaid's Tale by Margaret Atwood
(10, 4); -- Murder on the Orient Express by Agatha Christie

INSERT INTO authors (first_name, last_name) VALUES ('George', 'Orwell');
INSERT INTO book_authors (book_id, author_id) VALUES (5, 11); -- 1984 by George Orwell(Late addition of author)

-- Insert sample members
INSERT INTO members (first_name, last_name, email, join_date, is_active) VALUES
('Alice', 'Johnson', 'alice.johnson@email.com', '2023-01-15', TRUE),
('Bob', 'Smith', 'bob.smith@email.com', '2023-02-20', TRUE),
('Carol', 'Davis', 'carol.davis@email.com', '2023-03-10', TRUE),
('David', 'Wilson', 'david.wilson@email.com', '2022-11-05', FALSE), -- Inactive member
('Eva', 'Brown', 'eva.brown@email.com', '2023-04-22', TRUE),
('Frank', 'Miller', 'frank.miller@email.com', '2023-05-30', TRUE),
('Grace', 'Taylor', 'grace.taylor@email.com', '2023-01-08', TRUE),
('Henry', 'Anderson', 'henry.anderson@email.com', '2022-12-12', TRUE);

-- Insert into loans table
INSERT INTO loans (copy_id, member_id, loan_date, due_date, return_date) VALUES
-- Current active loans (return_date is NULL)
(3, 1, '2023-10-28', '2023-11-11', NULL),  -- Alice has Harry Potter copy 3
(4, 3, '2023-10-29', '2023-11-12', NULL),  -- Carol has Game of Thrones

-- Completed loans (return_date is set)
(1, 2, '2023-09-15', '2023-09-29', '2023-09-28'), -- Bob returned Harry Potter on time
(6, 5, '2023-10-01', '2023-10-15', '2023-10-20'), -- Eva returned The Hobbit 5 days late
(7, 6, '2023-10-05', '2023-10-19', '2023-10-18'), -- Frank returned Mockingbird on time
(9, 7, '2023-09-20', '2023-10-04', '2023-10-10'), -- Grace returned Pride & Prejudice 6 days late

-- Very overdue loan (for testing fines procedure)
(10, 8, '2023-09-01', '2023-09-15', NULL); -- Henry has One Hundred Years of Solitude (very overdue)

-- Insert into fines table
INSERT INTO fines (loan_id, member_id, amount, is_paid) VALUES
-- Fines for overdue books
(3, 5, 1.25, FALSE),  -- Eva's 5-day late return: 5 * $0.25 = $1.25
(5, 7, 1.50, TRUE),   -- Grace's 6-day late return: 6 * $0.25 = $1.50 (already paid)
(6, 8, 17.50, FALSE); -- Henry's book is 70 days overdue: 70 * $0.25 = $17.50
