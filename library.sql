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
    status enum('active', 'inactive') default 'active'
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
    status enum('available', 'on_loan', 'reserved', 'lost') default 'available',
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

