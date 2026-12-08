# EECS447_Library_System

**Course:** EECS447: Database Systems — Fall 2026

**Instructor:** Professor Hossein Saiedian

**Team Name:** DataBASED

## Table of Contents

* [1. Vision Statement](#1-project-overview)
* [2. Team Organization](#2-team-organization)
* [3. Project Status](#3-project-status)
* [4. Repository Structure](#4-repository-structure)

## Required installation

* MySQL installation

## Install MySQL

**Windows:** Link to [MySQL Community Server](https://dev.mysql.com/downloads/mysql/).

**MacOS:** Link to [MySQL Community Server](https://dev.mysql.com/downloads/mysql/) or use

```bash
brew install mysql
brew services start mysql
```

Link to [Homebrew Formulae](https://formulae.brew.sh/formula/mysql) for more information on the `brew` install

## How to run

1. Connect to MySQL as the root user:

   ```bash
   cd src
   mysql -u root
   ```

2. Run the Schema and Data sql files.

   *within the MySQL client*

   ```bash
   source library_schema.sql
   source library_data.sql
   ```

3. Run the test script and selected demo scripts, or run custom queries.

   *within the MySQL client*

   ```bash
   source library_test.sql
   source demo/add_book_item.sql
   source demo/add_digitalMedia_item.sql
   source demo/add_magazine_item.sql
   source demo/make_loan.sql
   source demo/make_reservation.sql
   source demo/return_loan.sql
   source demo/search_item.sql
   source demo/client_view.sql
   source demo/overdue_loans.sql
   source demo/item_summary.sql
   source demo/client_activity.sql
   \q
   ```

   Some of the `.sql` files in the demo folder have variables that you can adjust to change the output of the queries. For example you can change the `@client_id` to get a different user view.

   The some demo `.sql` files that add items, create loans, make reservations, or more change the database. The order of execution of the files and what values you use for variables vary the output of different queries.

   The `invalid_input_tests.sql` file is intended to test database constraints using invalid operations; the errors are expected as the output.


## 1. Project Overview

The Library database system is a database project designed to manage the operations of a library. The system stores, tracks, and generates reports of books, magazines, digital media,
client memberships, current loans, and more. The intended users for this system are Library staff and Clients. They will be able to manage item availability, client accounts,
borrowing and returning transactions, reservations, and late fees. It will even restrict the certain actions for Client users depending on their membership and loan status.
The project will follow the process and contain all artifacts/designs of the database from Domain modeling, Conceptual design, Logical design, to Physical Design and Data Population.

## 2. Team Organization

* **Team Administrator:** Kegan Firey

|Team Member|Contact Info|Role(s)|Availability|Computing platform experience|Programming language knowledge|
|---|---|---|---|---|---|
|Connor Eaton|connoreaton1o9@ku.edu|Developer|MWF 12pm-2pm, 3pm-5pm; TR 2pm-5pm|Windows, Linux|Python|
|Kegan Firey|keganf01@ku.edu|Team Administrator; Developer|MWF 9am-11am; WF 1pm-5pm; TR 4pm-5pm|Windows|Python, C++|
|Lydia Peng|lydia64peng@ku.edu|Developer|MWF 9am-1pm, 3pm-5pm; R 4pm-5pm|Windows, macOS|Python, C#, C++, HTML, JavaScript, SQL|
|Joseph Ubanda-Ruiz|jubanda@ku.edu|Developer|MWF 1pm-2pm, 3pm-4pm; T 12:15pm-4:00pm; R 12:15pm-2pm|Windows and macOS|Python, HTML, JavaScript, C, C++|

## 3. Project Status

* [x] Part 1: Vision Statement and Project Plan
* [x] Part 2: Domain Modeling and Requirements Engineering
* [x] Part 3: Conceptual Design (ER Diagram)
* [x] Part 4: Logical Design
* [x] Part 5: Physical Design and Data Population
* [x] Part 6: Project Demonstration

## 4. Repository Structure

* `docs/` — design documents and deliverables (vision statement, ER diagrams, logical design)
* `src/` - SQL files for the Physical Database design
* `src/demo/` - SQL files used for showing the functionality of the database
