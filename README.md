# Library_System_Project

Project Overview :-

The Library Management System is a web-based application designed to manage library operations efficiently. It allows members to browse, borrow, and return books while enabling administrators to manage books and monitor transactions. The system ensures proper tracking of borrowed books and provides a seamless user experience.

Features :-

For Members :-

User registration and login
Browse available books
Borrow books with a selected borrow date
View a list of borrowed books
Return borrowed books
For Admin :-

Admin login
Add, update, and delete books
View all borrowed books by members
Update book availability status
Tables (Database):-

user

id, name, email, password, role
books

id, title, author, status
transaction

id, user_id, book_id, title, author, borrow_date, return_date
Working Functionality :-

Member Login/Register :- Users can register and log in to borrow books.

Browse Books :- Members can see only available books.

Borrow Books :- Members select a book, choose a borrow date, and confirm the borrow.

Return Books :- Members can return borrowed books, which updates the book status to "Available".

Admin Management :- Admins can add new books, update book details, and view all transactions.
