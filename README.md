# The Webonomicon

**Project:** Build a complete, maintainable Python web application.

**Learner:** A beginner who wants to use AI to learn and build software without first becoming an experienced programmer.

**Development approach:** Learn a concept, build something using it, and verify that it works before moving on.

## The technology stack

| Purpose | Technology |
|---|---|
| Programming language | [Python][python] |
| Web framework | [FastAPI][fastapi] |
| Database | [SQLite][sqlite] |
| SQL query builder | [PyPika][pypika] |
| HTML generation | [htpy][htpy] |
| Server-driven interactions | [HTMX][htmx] |
| Browser interactions | [Alpine.js][alpine] |
| CSS framework | [Chota][chota] |
| Automated testing | [pytest][pytest] |
| Browser automation | [Playwright][playwright] |

## The learner

- Harper, 28, has a master's degree in animal physiology
  and now works for a mid-sized veterinary pharmaceutical company.
- She learned a bit of Unix shell and R in an undergraduate biostatistics course,
  then picked up Python in grad school.
  She spends several hours a week analyzing data with Polars
  and visualizing it with Altair,
  and is comfortable with basic Git commands.
- Harper recently became responsible for maintaining a small dashboard application.
  She believes a better understanding of how web applications work in general
  will help her debug and extend it.
- Harper has tried doing asynchronous online courses a couple of times,
  but strongly prefers learning in real time with other people.

## Part 1: How to use this curriculum

### The three-prompt learning method

Every section contains three prompts. They must be completed in order.

#### Prompt A: What is the next concept I need to understand?

The AI should act as a teacher.

**It should:**

- Introduce the next concept.
- Explain why the concept matters.
- Explain unfamiliar terminology.
- Use everyday examples and analogies.
- Explain how the concept relates to what we have already learned.
- Avoid introducing technologies or concepts that belong to later sections.

The AI should not immediately start writing code.

**Example of a good answer:**

If the topic is HTML, the AI might explain:

> HTML is the language used to describe the contents of a webpage. Think of it as the structure of a house. HTML defines the walls, doors and rooms, while CSS determines the colours and decoration.

It should then show a small example and explain each part.

#### Prompt B: What is the next thing I should build?

The AI should act as a practical development guide.

**It should:**

- Explain the objective.
- Identify the files involved.
- Provide manageable instructions.
- Write code in small steps.
- Explain the code as it is introduced.
- Reuse existing working code.
- Avoid unnecessary dependencies.
- Avoid making unrelated changes.

**Example of a good answer:**

If the topic is HTML, the AI might say:

> Create a file called index.html. Add a basic HTML document containing a heading, paragraph and button. Save the file and open it in your browser.

It should then provide the complete code and explain each line.

#### Prompt C: How do I tell it's working?

The AI should act as a testing coach.

**It should:**

- Explain what success looks like.
- Give precise instructions for testing.
- Explain expected results.
- Identify common errors.
- Explain how to diagnose those errors.
- Confirm that the current step is complete before moving on.

**Example of a good answer:**

> If the page displays the heading, paragraph and button in your browser, the HTML is working. If the browser displays raw code, check that the file has an .html extension rather than .txt.

### Rules for the AI throughout the curriculum

**The following instructions apply to every prompt:**

- Assume I am a complete beginner.
- Never assume I know a technical term.
- Introduce each technology before asking me to use it.
- Explain the theory before providing implementation instructions.
- Never refer to future concepts as though I already understand them.
- Explain every new file and dependency.
- Give complete, working examples.
- Explain how new code connects to existing code.
- Do not rewrite working code unnecessarily.
- Do not introduce unnecessary frameworks or abstractions.
- Do not proceed when a previous step has not been verified.
- When something fails, help diagnose it before continuing.
- Keep a record of the current project structure and completed functionality.
- Prefer simple, understandable solutions over clever solutions.
- Do not silently change the agreed technology stack.

## Part 2: The 100 sections and 300 prompts

### Phase 1: Understanding web applications

**Objective:** Understand the fundamental concepts behind a web application before writing code.

#### Section 1: What is a web application?

##### 1A. What is the next concept I need to understand?

**Prompt:**

- I want to build a web application with your assistance, but I am a beginner.
- Explain what a web application is.
- Introduce the difference between a website and a web application. Explain what a web browser, web server, user and application are.
- Use an everyday example of an application that allows people to register, log in and manage information.
- Explain every technical term in plain English. Do not write code yet.

**Example answer:**

A website primarily presents information. A web application allows people to interact with information and perform tasks.

For example, a simple customer-management application lets someone log in, view customer records, add new customers and edit existing records.

##### 1B. What is the next thing I should build?

**Prompt:**

- Help me sketch the basic structure of the application we intend to build.
- Describe its main screens and what users will be able to do.
- Do not write code. Create a simple written description of the application, including a homepage, login page, dashboard and records page.

**Example answer:**

Our initial application will have four screens:

- Homepage: introduces the application.
- Login: allows an existing user to sign in.
- Dashboard: displays a summary.
- Records: allows users to view and manage information.

##### 1C. How do I tell it's working?

**Prompt:**

- Review the application description.
- Give me a checklist to verify that I understand the difference between a website and a web application and can describe the purpose of each proposed screen.
- Ask me a few beginner-friendly questions and correct any misunderstandings.

**Example answer:**

Success means I can explain that the dashboard is a screen within the application and that the application must process information, not simply display static text.

#### Section 2: How the internet works

##### 2A. What is the next concept I need to understand?

**Prompt:**

- Explain how information travels between a web browser and a web server.
- Introduce URLs, HTTP, requests and responses.
- Explain each term using an analogy.
- Show a simple diagram of a browser requesting a webpage and receiving it from a server.
- Do not introduce FastAPI or any programming framework yet.

**Example answer:**

A URL is the address of a webpage. An HTTP request is a message asking a server to do something. An HTTP response is the server's reply.

##### 2B. What is the next thing I should build?

**Prompt:**

- Help me create a simple diagram showing how someone opens our application in a browser.
- Show the browser, internet connection, server and returned webpage.
- Explain what each part does.

**Example answer:**

Browser → HTTP request → Web server → HTTP response → Browser displays webpage.

##### 2C. How do I tell it's working?

**Prompt:**

- Explain how I can observe requests and responses when visiting an ordinary website.
- Show me how to use the browser's developer tools to inspect a webpage request and its response status.

**Example answer:**

A successful page request commonly returns HTTP status 200, meaning the request succeeded.

#### Section 3: Introduction to HTML

##### 3A. What is the next concept I need to understand?

**Prompt:**

- Introduce HTML (HyperText Markup Language).
- Explain that HTML describes the structure and content of webpages.
- Explain elements, tags, attributes and nesting using simple examples.
- Introduce headings, paragraphs, links, buttons and forms.
- Do not assume I know HTML terminology.

**Example answer:**

A heading is represented by an HTML heading element such as h1. A paragraph uses p. An opening tag and closing tag surround the content.

##### 3B. What is the next thing I should build?

**Prompt:**

- Help me create my first HTML page.
- Create a file called index.html containing:
  - A page title.
  - A main heading.
  - Two paragraphs.
  - A link.
  - A button.
- Explain every line of code.

**Example answer:**

```html
<!doctype html>
<html>
<head>
    <title>My First Application</title>
</head>
<body>
    <h1>Welcome</h1>
    <p>This is my first webpage.</p>
    <a href="#">Learn more</a>
    <button>Click me</button>
</body>
</html>
```

##### 3C. How do I tell it's working?

**Prompt:**

- Show me how to open the HTML file in my browser.
- Explain what I should see and how to diagnose problems if the page does not display correctly.

**Example answer:**

The browser should display the heading, paragraph, link and button. The browser should not display the HTML tags as ordinary text.

#### Section 4: Introduction to CSS

##### 4A. What is the next concept I need to understand?

**Prompt:**

- Introduce CSS (Cascading Style Sheets).
- Explain that CSS controls the appearance of HTML.
- Introduce selectors, properties and values.
- Explain colours, fonts, backgrounds, borders and spacing.
- Use examples that build on our existing HTML page.

**Example answer:**

HTML creates a heading. CSS can make that heading blue, larger and centered.

##### 4B. What is the next thing I should build?

**Prompt:**

- Add a CSS file called style.css to our project.
- Use it to change the colours, fonts, spacing and appearance of the existing HTML page.
- Explain how the HTML file connects to the CSS file.

**Example answer:**

```css
body {
    font-family: Arial, sans-serif;
    margin: 30px;
}

h1 {
    color: blue;
}
```

##### 4C. How do I tell it's working?

**Prompt:**

- Show me how to verify that the CSS file is loading.
- Explain how to use the browser's developer tools to inspect an element and identify styling problems.

**Example answer:**

The heading should appear blue. If it does not, check that the stylesheet filename and path in the HTML file are correct.

#### Section 5: Responsive web design

##### 5A. What is the next concept I need to understand?

**Prompt:**

- Explain responsive web design.
- Explain why a webpage must adapt to different screen sizes.
- Introduce viewport settings, flexible widths and CSS media queries.
- Use examples suitable for a beginner.

**Example answer:**

A responsive page adapts its layout to the available screen space. A navigation bar might appear horizontally on a desktop and vertically on a phone.

##### 5B. What is the next thing I should build?

**Prompt:**

- Modify our existing webpage so that it works on desktop and mobile.
- Use a flexible layout and a simple CSS media query.
- Explain every change.

**Example answer:**

Create a media query that reduces margins and stacks content vertically on narrow screens.

##### 5C. How do I tell it's working?

**Prompt:**

- Show me how to test the page at different screen widths using browser developer tools.
- Explain what successful responsive behaviour looks like.

**Example answer:**

At a narrow mobile width, text should remain readable, content should fit the screen and horizontal scrolling should not be necessary.

#### Section 6: Introduction to JavaScript

##### 6A. What is the next concept I need to understand?

**Prompt:**

- Introduce JavaScript.
- Explain how it allows webpages to respond to user actions.
- Introduce events, functions, variables and simple browser interactions.
- Explain how JavaScript differs from HTML and CSS.

**Example answer:**

HTML creates a button. CSS styles it. JavaScript can make something happen when someone clicks it.

##### 6B. What is the next thing I should build?

**Prompt:**

- Add a small JavaScript file to our existing webpage.
- Create a button that displays a message when clicked.
- Create another interaction that shows and hides a paragraph.
- Explain every line.

**Example answer:**

```javascript
function showMessage() {
    alert("Hello!");
}
```

##### 6C. How do I tell it's working?

**Prompt:**

- Show me how to test both JavaScript interactions.
- Explain how to identify JavaScript errors in the browser console.

**Example answer:**

Clicking the button should display a message. The browser console should not show an uncaught JavaScript error.

#### Section 7: Understanding frontend and backend

##### 7A. What is the next concept I need to understand?

**Prompt:**

- Explain frontend and backend development.
- Introduce the browser as the place where the frontend runs and the server as the place where backend code runs.
- Explain what each part is responsible for.

**Example answer:**

The frontend displays a login form. The backend checks the submitted credentials and decides whether access should be granted.

##### 7B. What is the next thing I should build?

**Prompt:**

- Create a diagram illustrating the frontend and backend of our planned application.
- Show where HTML, CSS and JavaScript run, and where Python and the database will eventually run.
- Do not implement the backend yet.

**Example answer:**

- Browser: HTML, CSS and JavaScript.
- Server: Python application and database access.

##### 7C. How do I tell it's working?

**Prompt:**

- Ask me to describe the responsibilities of the frontend and backend using our login example.
- Correct any misunderstandings.

**Example answer:**

I should understand that displaying the login form is a frontend task, while verifying the password is a backend task.

#### Section 8: Introduction to databases

##### 8A. What is the next concept I need to understand?

**Prompt:**

- Explain what a database is and why applications need one.
- Introduce tables, rows, columns, records and primary keys.
- Use a user database as an example.
- Do not introduce SQL yet.

**Example answer:**

A database is an organized place to store information. A table is similar to a spreadsheet, with columns describing fields and rows containing individual records.

##### 8B. What is the next thing I should build?

**Prompt:**

- Design a simple users table on paper.
- Include an ID, name, email address and account creation date.
- Show three example records.
- Explain why each column exists.

**Example answer:**

| ID | Name | Email |
|---|---|---|
| 1 | Alex | alex@example.com |
| 2 | Sam | sam@example.com |
| 3 | Taylor | taylor@example.com |

##### 8C. How do I tell it's working?

**Prompt:**

Give me a small exercise to check that I understand tables, rows, columns and primary keys.

**Example answer:**

I should be able to explain that ID 2 identifies one particular user record and that the email column stores email addresses.

#### Section 9: Introduction to Python

##### 9A. What is the next concept I need to understand?

**Prompt:**

- Introduce Python as the programming language we will use for the backend.
- Explain what programming means and introduce variables, strings, numbers, Boolean values and functions.
- Use small examples.

**Example answer:**

A variable is a named place to keep a value. name = "Alex" stores a text value under the name name.

##### 9B. What is the next thing I should build?

**Prompt:**

- Create a simple Python program that stores a user's name, age and email address.
- Display those values on the screen.
- Explain every line.

**Example answer:**

```python
name = "Alex"
age = 25
email = "alex@example.com"

print(name, age, email)
```

##### 9C. How do I tell it's working?

**Prompt:**

- Show me how to run the program and verify its output.
- Explain how to recognize common errors such as misspelled variable names.

**Example answer:**

The terminal should display Alex, 25 and the example email address.

#### Section 10: Putting the concepts together

##### 10A. What is the next concept I need to understand?

**Prompt:**

- Review everything learned so far.
- Explain how a browser, HTML, CSS, JavaScript, Python, a server and a database eventually work together.
- Use the example of someone registering for an application.
- Do not introduce any new technology.

**Example answer:**

The browser displays a registration form. Python processes the submitted information. The database stores the new account. The server sends a response to the browser.

##### 10B. What is the next thing I should build?

**Prompt:**

- Create a simple written blueprint for our application.
- Describe the pages, information and actions it will support.
- Keep the initial scope small.

**Example answer:**

The first version will allow users to register, log in, view a dashboard and manage records.

##### 10C. How do I tell it's working?

**Prompt:**

- Review the blueprint and create a list of requirements that can be tested later.
- Explain how we will know when each feature is complete.

**Example answer:**

A registration feature will be complete when a valid user can submit the form and the account is stored successfully.

### Phase 2: Preparing the development environment

**Objective:** Install and understand the tools required to build the application.

#### Section 11: Understanding the terminal

##### 11A. What is the next concept I need to understand?

**Prompt:**

- Explain what a terminal is.
- Introduce commands, directories, file paths and the current working directory.
- Explain why developers use terminals.

**Example answer:**

A terminal is a text-based way of giving instructions to a computer. The command pwd shows the current directory on many Unix-like systems.

##### 11B. What is the next thing I should build?

**Prompt:**

- Guide me through creating a project folder using the terminal.
- Show how to enter the folder, list its contents and create another folder inside it.
- Provide operating-system-specific instructions.

**Example answer:**

On macOS or Linux:

```bash
mkdir my-application
cd my-application
mkdir notes
```

##### 11C. How do I tell it's working?

**Prompt:**

- Show me how to verify that the project folder and notes folder exist.
- Explain what to do if a command is not recognized.

**Example answer:**

Running ls should display the notes folder inside the project directory.

#### Section 12: Installing Python

##### 12A. What is the next concept I need to understand?

**Prompt:**

- Explain how Python is installed and how the computer executes Python programs.
- Explain the difference between Python source code and the Python interpreter.

**Example answer:**

The interpreter reads Python instructions and executes them.

##### 12B. What is the next thing I should build?

**Prompt:**

- Guide me through installing Python on my operating system.
- Show me how to create a file called hello.py containing a simple message.

**Example answer:**

```python
print("Hello, world!")
```

##### 12C. How do I tell it's working?

**Prompt:**

- Show me how to run the Python program from the terminal.
- Explain how to verify the Python version.

**Example answer:**

Running python hello.py or the appropriate operating-system command should display Hello, world!.

#### Section 13: Installing a code editor

##### 13A. What is the next concept I need to understand?

**Prompt:**

- Explain what a code editor is and why developers use one.
- Introduce Visual Studio Code as our chosen editor.
- Explain the difference between editing code and executing code.

**Example answer:**

A code editor helps us write and organize files. Python executes the files; the editor itself does not normally execute the program.

##### 13B. What is the next thing I should build?

**Prompt:**

- Guide me through installing Visual Studio Code.
- Open our project folder, create a Python file and enter a simple program.

**Example answer:**

Create hello.py and enter print("Hello from VS Code").

##### 13C. How do I tell it's working?

**Prompt:**

- Show me how to save the file and run it from the terminal.
- Explain how to confirm that the correct project folder is open.

**Example answer:**

The terminal should display the message from the file in our project folder.

#### Section 14: Understanding Python packages

##### 14A. What is the next concept I need to understand?

**Prompt:**

- Explain what a Python package is.
- Introduce reusable libraries and explain why programmers install packages instead of writing every feature themselves.
- Introduce pip as Python's package installer.

**Example answer:**

A package is reusable code written by other developers. Pip downloads and installs packages into our Python environment.

##### 14B. What is the next thing I should build?

**Prompt:**

- Demonstrate installing a small, harmless Python package in our project environment.
- Show how to check that it is installed.

**Example answer:**

```bash
python -m pip install requests
```

##### 14C. How do I tell it's working?

**Prompt:**

- Show me how to inspect the installed package and import it from Python.
- Explain how to diagnose an installation failure.

**Example answer:**

python -m pip show requests should display package information.

#### Section 15: Understanding virtual environments

##### 15A. What is the next concept I need to understand?

**Prompt:**

- Explain what a Python virtual environment is.
- Explain why different projects may need different package versions.
- Use a simple analogy.

**Example answer:**

A virtual environment is like a separate toolbox for one project. Installing a package in one project's environment does not automatically install it in another project's environment.

##### 15B. What is the next thing I should build?

**Prompt:**

- Create a virtual environment for our application.
- Show how to activate and deactivate it on my operating system.
- Explain how package installation works inside it.

**Example answer:**

```bash
python -m venv .venv
```

Then activate the environment using the command appropriate for the operating system.

##### 15C. How do I tell it's working?

**Prompt:**

Show me how to confirm that the virtual environment is active and that Python packages are being installed into it.

**Example answer:**

The terminal should indicate the environment is active, and the Python executable should point to the project's virtual environment.

#### Section 16: Organizing project files

##### 16A. What is the next concept I need to understand?

**Prompt:**

- Explain why applications use folders and separate files.
- Introduce Python files, HTML files, CSS files, JavaScript files and configuration files.
- Explain what each is for.

##### 16B. What is the next thing I should build?

**Prompt:**

- Create a simple project folder structure.
- Include only the files and folders that we currently need.
- Explain the purpose of each one.

##### 16C. How do I tell it's working?

**Prompt:**

- Check the project structure and verify that each file is in the correct location.
- Explain how to open and edit each file in Visual Studio Code.

#### Section 17: Understanding application configuration

##### 17A. What is the next concept I need to understand?

**Prompt:**

- Explain application configuration and environment variables.
- Introduce the idea that settings such as application mode, database location and secret keys should be configurable without changing source code.
- Explain why secrets must be protected.

##### 17B. What is the next thing I should build?

**Prompt:**

- Create an example .env.example file and a simple configuration approach.
- Explain which values belong in configuration and which belong in application code.
- Do not introduce a configuration framework unnecessarily.

##### 17C. How do I tell it's working?

**Prompt:**

- Demonstrate changing a harmless application setting and verifying that the application reads the new value.
- Explain how to ensure real secret files are excluded from version control.

#### Section 18: Verify the development environment

##### 18A. What is the next concept I need to understand?

**Prompt:**

- Explain how all our development tools fit together.
- Review Python, the virtual environment, Visual Studio Code and the terminal.

##### 18B. What is the next thing I should build?

**Prompt:**

- Create a simple Python program in our project.
- Save it and document how to run it.

##### 18C. How do I tell it's working?

**Prompt:**

- Perform a complete environment check.
- Verify that Python runs, the virtual environment activates and the editor opens the project.
- Produce a checklist of successful results.

### Phase 3: Learning Python through practical examples

**Objective:** Become comfortable with the Python concepts needed to understand our application.

#### Section 19: Python data types

##### 19A. What is the next concept I need to understand?

**Prompt:**

- Explain Python data types.
- Introduce strings, integers, floating-point numbers and Boolean values.
- Explain why different kinds of information have different types.

##### 19B. What is the next thing I should build?

**Prompt:**

- Create a Python program that stores a person's name, age, email address and account status.
- Display each value with a descriptive label.

##### 19C. How do I tell it's working?

**Prompt:**

- Run the program and verify that each value displays correctly.
- Demonstrate what happens when a number is accidentally treated as text.

#### Section 20: Python decisions

##### 20A. What is the next concept I need to understand?

**Prompt:**

- Explain conditional statements using if, elif and else.
- Show how a program chooses between different actions.

##### 20B. What is the next thing I should build?

**Prompt:**

- Create a program that checks whether a user is old enough to access a fictional service.
- Use simple conditions and explain the code.

##### 20C. How do I tell it's working?

**Prompt:**

- Test the program with values above, below and equal to the required age.
- Explain the expected output.

#### Section 21: Python loops

##### 21A. What is the next concept I need to understand?

**Prompt:**

- Explain what loops are.
- Introduce for and while loops.
- Use an everyday example of repeating a task.

##### 21B. What is the next thing I should build?

**Prompt:**

- Create a program that displays a list of five users using a loop.
- Explain how the loop processes each user.

##### 21C. How do I tell it's working?

**Prompt:**

- Run the program and verify that every user is displayed once.
- Explain what could cause an infinite loop.

#### Section 22: Python functions

##### 22A. What is the next concept I need to understand?

**Prompt:**

- Explain functions and why they are useful.
- Introduce function names, arguments, return values and function calls.

##### 22B. What is the next thing I should build?

**Prompt:**

- Create functions that:
  - Format a person's name.
  - Check whether an email field is empty.
  - Return a greeting.
- Explain each function.

##### 22C. How do I tell it's working?

**Prompt:**

- Call each function with different values.
- Show me how to recognize a correct return value and a missing return statement.

#### Section 23: Lists and dictionaries

##### 23A. What is the next concept I need to understand?

**Prompt:**

- Explain Python lists and dictionaries.
- Show how lists hold multiple items and dictionaries associate names with values.

##### 23B. What is the next thing I should build?

**Prompt:**

- Create a list of dictionaries representing five users.
- Demonstrate adding a user, finding a user and updating a user's information.

##### 23C. How do I tell it's working?

**Prompt:**

Run the program and verify that additions and updates produce the expected results.

#### Section 24: Python modules

##### 24A. What is the next concept I need to understand?

**Prompt:**

- Explain Python modules.
- Explain how functions can be placed in separate files and imported into another file.

##### 24B. What is the next thing I should build?

**Prompt:**

- Create two Python files.
- Put a few reusable functions in one file and import them into the other.
- Explain the import statement.

##### 24C. How do I tell it's working?

**Prompt:**

- Run the main file and verify that the imported functions work.
- Explain common import-path errors.

#### Section 25: Python error handling

##### 25A. What is the next concept I need to understand?

**Prompt:**

- Explain Python errors and exceptions.
- Introduce try, except and finally.
- Explain why programs should handle expected errors gracefully.

##### 25B. What is the next thing I should build?

**Prompt:**

- Create a program that asks for a number and handles invalid input without crashing.
- Explain how the error-handling code works.

##### 25C. How do I tell it's working?

**Prompt:**

- Test valid input, invalid text and empty input.
- Explain the expected result in each case.

#### Section 26: Reading and writing files

##### 26A. What is the next concept I need to understand?

**Prompt:**

- Explain how Python reads and writes files.
- Introduce file paths, opening files, reading contents and saving contents.

##### 26B. What is the next thing I should build?

**Prompt:**

- Create a program that writes a person's name to a text file and then reads it back.
- Explain the file operations.

##### 26C. How do I tell it's working?

**Prompt:**

- Run the program and verify that the file is created and contains the expected information.
- Explain what happens if the file cannot be found.

#### Section 27: Input validation

##### 27A. What is the next concept I need to understand?

**Prompt:**

- Explain why programs must validate information supplied by users.
- Introduce required fields, allowed values and basic email validation.

##### 27B. What is the next thing I should build?

**Prompt:**

- Create a Python function that checks whether a registration record contains a name and a valid-looking email address.
- Explain the limitations of simple email validation.

##### 27C. How do I tell it's working?

**Prompt:**

- Test valid information, missing information and incorrectly formatted email addresses.
- Show the expected results.

#### Section 28: Build a command-line application

##### 28A. What is the next concept I need to understand?

**Prompt:**

- Explain CRUD operations: Create, Read, Update and Delete.
- Explain why most information-management applications need these four operations.

##### 28B. What is the next thing I should build?

**Prompt:**

- Build a small command-line application that allows someone to add, view, edit and delete records.
- Use lists, dictionaries, functions and loops.
- Keep the code beginner-friendly.

##### 28C. How do I tell it's working?

**Prompt:**

- Provide a complete test sequence demonstrating all four operations.
- Explain the expected output after each action.

### Phase 4: Learning SQLite and database queries

**Objective:** Store and retrieve information using a simple local database.

#### Section 29: Understanding SQL

##### 29A. What is the next concept I need to understand?

**Prompt:**

- Introduce SQL.
- Explain that it is a language used to communicate with relational databases.
- Introduce SELECT, INSERT, UPDATE and DELETE.

##### 29B. What is the next thing I should build?

**Prompt:**

- Write a few simple SQL statements using a hypothetical users table.
- Explain each statement without executing it yet.

##### 29C. How do I tell it's working?

**Prompt:**

- Give me small SQL reading exercises.
- Ask me to identify what each query would do and explain the correct answer.

#### Section 30: Introduction to SQLite

##### 30A. What is the next concept I need to understand?

**Prompt:**

- Introduce SQLite.
- Explain that it is a relational database stored in a file.
- Explain why we do not need to install and administer a separate database server.

##### 30B. What is the next thing I should build?

**Prompt:**

- Create a SQLite database file for our application.
- Use a simple Python example to open the database.
- Explain what the database file represents.

##### 30C. How do I tell it's working?

**Prompt:**

- Show me how to verify that the database file exists and that Python can open it.
- Explain how to diagnose permission and file-path problems.

#### Section 31: Database tables

##### 31A. What is the next concept I need to understand?

**Prompt:**

- Explain database tables, columns, rows, primary keys and data types.
- Introduce basic SQL table creation.

##### 31B. What is the next thing I should build?

**Prompt:**

- Create a users table in our SQLite database.
- Include an integer ID, name, email address and creation date.
- Explain every SQL statement.

##### 31C. How do I tell it's working?

**Prompt:**

Show me how to inspect the database and verify that the users table exists with the correct columns.

#### Section 32: Adding records

##### 32A. What is the next concept I need to understand?

**Prompt:**

- Explain how INSERT statements add records to a database.
- Explain the difference between a column and the value inserted into it.

##### 32B. What is the next thing I should build?

**Prompt:**

- Insert three example users into our SQLite users table.
- Explain the SQL statement and how SQLite generates primary keys.

##### 32C. How do I tell it's working?

**Prompt:**

Retrieve the inserted records and verify that all three appear correctly.

#### Section 33: Retrieving records

##### 33A. What is the next concept I need to understand?

**Prompt:**

- Explain SQL SELECT statements.
- Introduce WHERE, ORDER BY and LIMIT.
- Use examples involving our users table.

##### 33B. What is the next thing I should build?

**Prompt:**

Create queries that retrieve all users, retrieve one user by ID and retrieve users in alphabetical order.

##### 33C. How do I tell it's working?

**Prompt:**

- Run each query and verify that the correct records are returned.
- Explain how to identify incorrect filtering conditions.

#### Section 34: Updating and deleting records

##### 34A. What is the next concept I need to understand?

**Prompt:**

- Explain SQL UPDATE and DELETE.
- Explain why WHERE conditions are important and what can happen if they are omitted.

##### 34B. What is the next thing I should build?

**Prompt:**

- Update one user's email address and delete another user's record.
- Use explicit WHERE conditions.

##### 34C. How do I tell it's working?

**Prompt:**

- Retrieve the affected records and verify that the update and deletion occurred correctly.
- Explain how to avoid accidental changes to every record.

#### Section 35: Python sqlite3

##### 35A. What is the next concept I need to understand?

**Prompt:**

- Introduce Python's built-in sqlite3 library.
- Explain that it allows Python programs to connect to SQLite and execute SQL.
- Introduce connections, cursors and transactions.

##### 35B. What is the next thing I should build?

**Prompt:**

- Create a Python file that connects to our database, retrieves users and displays them.
- Explain every line.

##### 35C. How do I tell it's working?

**Prompt:**

- Run the Python program and compare its output with the records stored in SQLite.
- Explain how to diagnose database connection errors.

#### Section 36: Safe database queries

##### 36A. What is the next concept I need to understand?

**Prompt:**

- Explain SQL injection.
- Show why directly combining user-supplied text with SQL statements can be dangerous.
- Introduce parameterized queries.

##### 36B. What is the next thing I should build?

**Prompt:**

- Modify our database functions to use sqlite3 placeholders and bound parameters for all user-supplied values.
- Explain the difference between SQL code and parameter values.

##### 36C. How do I tell it's working?

**Prompt:**

- Test ordinary input, input containing apostrophes and unusual characters.
- Verify that the input is treated as data rather than executable SQL.

#### Section 37: Introduction to PyPika

##### 37A. What is the next concept I need to understand?

**Prompt:**

- Introduce PyPika as a Python SQL query builder.
- Explain that it constructs SQL statements through Python expressions.
- Explain the difference between writing SQL manually and building it with PyPika.
- Explain what a query builder does and does not do.

##### 37B. What is the next thing I should build?

**Prompt:**

- Install PyPika.
- Create a small example that constructs a SELECT query for the users table.
- Display the generated SQL.
- Explain each part of the Python expression.

##### 37C. How do I tell it's working?

**Prompt:**

- Run the example and verify that PyPika generates the expected SQL.
- Compare the generated SQL with the equivalent statement written manually.

#### Section 38: Combine PyPika and sqlite3

##### 38A. What is the next concept I need to understand?

**Prompt:**

- Explain how PyPika and sqlite3 work together.
- Explain that PyPika constructs SQL while sqlite3 executes it.
- Explain parameter binding and why generated SQL must not be treated as automatically safe for arbitrary user input.

##### 38B. What is the next thing I should build?

**Prompt:**

- Create a small database module that uses PyPika to build suitable queries and sqlite3 to execute them.
- Support retrieving users and adding records.
- Use safe parameter binding for user-provided values. If a particular query-builder operation cannot produce a safely parameterized query, use a simple parameterized sqlite3 statement instead.
- Do not introduce an ORM, model classes or repository framework.

##### 38C. How do I tell it's working?

**Prompt:**

- Test retrieving and inserting records.
- Verify that the generated SQL is correct and that user-supplied values are safely bound.
- Explain the difference between query construction and execution.

### Phase 5: Learning FastAPI

**Objective:** Turn our Python program into a working web application.

#### Section 39: What is FastAPI?

##### 39A. What is the next concept I need to understand?

**Prompt:**

- Introduce FastAPI as our Python web framework.
- Explain what a framework does and how FastAPI receives browser requests and returns responses.
- Explain why we are choosing it.

##### 39B. What is the next thing I should build?

**Prompt:**

- Create a simple FastAPI application that returns a welcome message.
- Explain the structure of the application.

##### 39C. How do I tell it's working?

**Prompt:**

- Show me how to verify that the application can respond to a browser request.
- Explain the expected response.

#### Section 40: Installing FastAPI

##### 40A. What is the next concept I need to understand?

**Prompt:**

- Explain how FastAPI is installed as a Python package.
- Explain how it relates to our virtual environment.

##### 40B. What is the next thing I should build?

**Prompt:**

- Install FastAPI in our virtual environment.
- Create the smallest possible application with one route.
- Explain every line.

##### 40C. How do I tell it's working?

**Prompt:**

- Verify that FastAPI is installed and that the application imports successfully.
- Explain common installation errors.

#### Section 41: Running the server

##### 41A. What is the next concept I need to understand?

**Prompt:**

- Introduce Uvicorn.
- Explain that it runs our FastAPI application as a web server.
- Explain the difference between our Python application and the program that serves it over HTTP.

##### 41B. What is the next thing I should build?

**Prompt:**

- Install Uvicorn and run our application locally.
- Explain the command used to start the server.

##### 41C. How do I tell it's working?

**Prompt:**

- Open the application in a browser.
- Explain how to recognize successful startup and how to diagnose port conflicts.

#### Section 42: Application routes

##### 42A. What is the next concept I need to understand?

**Prompt:**

- Explain what a route is in a web application.
- Explain how URLs connect to Python functions.

##### 42B. What is the next thing I should build?

**Prompt:**

- Create homepage, about and contact routes in FastAPI.
- Return a simple response from each route.

##### 42C. How do I tell it's working?

**Prompt:**

- Visit each URL and verify that it displays the correct response.
- Test an unknown URL and explain the result.

#### Section 43: HTTP methods

##### 43A. What is the next concept I need to understand?

**Prompt:**

- Explain HTTP GET and POST.
- Explain why retrieving information and submitting information are different operations.

##### 43B. What is the next thing I should build?

**Prompt:**

- Create one GET route and one POST route.
- Demonstrate sending information to the POST route.

##### 43C. How do I tell it's working?

**Prompt:**

- Test both routes and explain the expected responses.
- Show how to inspect the request method in browser developer tools.

#### Section 44: HTML forms and FastAPI

##### 44A. What is the next concept I need to understand?

**Prompt:**

- Explain how HTML forms send information to a web server.
- Introduce form fields, input names and submitted values.

##### 44B. What is the next thing I should build?

**Prompt:**

- Create a contact form that submits a name and email address to FastAPI.
- Display the submitted information in the response.

##### 44C. How do I tell it's working?

**Prompt:**

- Submit different values and verify that FastAPI receives them correctly.
- Explain how to diagnose missing form fields.

#### Section 45: Understanding Pydantic

##### 45A. What is the next concept I need to understand?

**Prompt:**

- Introduce Pydantic.
- Explain that it checks whether incoming information has the expected structure and data types.
- Explain how FastAPI uses it.

##### 45B. What is the next thing I should build?

**Prompt:**

- Create a simple Pydantic data model for a user with a name and email address.
- Use it to validate a submitted request.

##### 45C. How do I tell it's working?

**Prompt:**

- Test valid and invalid data.
- Explain the validation response and what information it provides.

#### Section 46: Connecting FastAPI to SQLite

##### 46A. What is the next concept I need to understand?

**Prompt:**

- Explain how a web request can cause Python to retrieve information from SQLite.
- Introduce the idea of a database connection used by a route.
- Explain how connections and transactions are managed.

##### 46B. What is the next thing I should build?

**Prompt:**

- Connect our FastAPI application to the existing SQLite database.
- Create a route that retrieves users and returns their information.
- Use our existing database functions.

##### 46C. How do I tell it's working?

**Prompt:**

- Open the route in a browser and verify that the database records are returned.
- Explain how to diagnose database path and connection problems.

#### Section 47: Saving information through FastAPI

##### 47A. What is the next concept I need to understand?

**Prompt:**

- Explain the process of saving browser-submitted information to a database.
- Explain the responsibilities of form handling, validation and database execution.

##### 47B. What is the next thing I should build?

**Prompt:**

- Create a user registration form that sends information to FastAPI and saves a record in SQLite.
- Use safe parameterized SQL.

##### 47C. How do I tell it's working?

**Prompt:**

- Submit a new user and verify that the record appears in SQLite.
- Submit invalid information and verify that it is rejected.

#### Section 48: First database-backed web application

##### 48A. What is the next concept I need to understand?

**Prompt:**

- Explain how the components we have built work together.
- Review FastAPI, Python, SQLite, sqlite3 and PyPika.

##### 48B. What is the next thing I should build?

**Prompt:**

- Build a simple web application that allows users to add, view, edit and delete records.
- Use our existing technologies and keep the HTML simple.

##### 48C. How do I tell it's working?

**Prompt:**

- Provide an end-to-end test sequence covering all four operations.
- Verify that changes persist after restarting the application.

### Phase 6: Introducing htpy

**Objective:** Generate HTML directly from Python instead of using a separate template language.

#### Section 49: What is htpy?

##### 49A. What is the next concept I need to understand?

**Prompt:**

- Introduce htpy.
- Explain that it allows Python to construct HTML elements and pages.
- Compare generating HTML using Python functions with writing HTML in separate template files.
- Explain why we are choosing htpy rather than Jinja2.

##### 49B. What is the next thing I should build?

**Prompt:**

- Install htpy.
- Create a simple Python function that generates a heading and paragraph.
- Display the resulting HTML through FastAPI.

##### 49C. How do I tell it's working?

**Prompt:**

- Open the route in a browser and verify that the heading and paragraph display correctly.
- Explain how to inspect the generated HTML.

#### Section 50: Creating HTML elements

##### 50A. What is the next concept I need to understand?

**Prompt:**

- Explain how htpy represents HTML elements.
- Introduce element names, nested elements and text content.

##### 50B. What is the next thing I should build?

**Prompt:**

- Use htpy to create a heading, paragraph, list and button.
- Explain the Python syntax.

##### 50C. How do I tell it's working?

**Prompt:**

- Display the generated page in a browser and inspect the resulting HTML.
- Verify that the elements are nested correctly.

#### Section 51: HTML attributes

##### 51A. What is the next concept I need to understand?

**Prompt:**

- Explain HTML attributes.
- Introduce IDs, classes, links, input types and form attributes.
- Explain how htpy represents these attributes.

##### 51B. What is the next thing I should build?

**Prompt:**

- Create a link, button and form using htpy.
- Add appropriate attributes to each element.

##### 51C. How do I tell it's working?

**Prompt:**

- Inspect the generated HTML and verify that all attributes have the expected values.
- Click the link and test the form.

#### Section 52: Nested HTML structures

##### 52A. What is the next concept I need to understand?

**Prompt:**

- Explain how webpages contain nested elements.
- Use an example of a page containing a header, navigation, main section and footer.

##### 52B. What is the next thing I should build?

**Prompt:**

Create a Python function using htpy that generates a complete basic page layout.

##### 52C. How do I tell it's working?

**Prompt:**

- Display the page and inspect the generated HTML.
- Verify that all sections appear in the correct order.

#### Section 53: Reusable page layouts

##### 53A. What is the next concept I need to understand?

**Prompt:**

- Explain why applications reuse common page layouts.
- Introduce reusable Python functions and explain how they reduce duplication.

##### 53B. What is the next thing I should build?

**Prompt:**

- Create a reusable layout function containing the application header, navigation, main content and footer.
- Use it on two different pages.

##### 53C. How do I tell it's working?

**Prompt:**

- Open both pages.
- Verify that they share the same layout but display different main content.

#### Section 54: Reusable HTML components

##### 54A. What is the next concept I need to understand?

**Prompt:**

- Explain reusable interface components.
- Use buttons, form fields and notification messages as examples.

##### 54B. What is the next thing I should build?

**Prompt:**

- Create reusable htpy functions for buttons, form fields and notifications.
- Explain how each function accepts information and produces HTML.

##### 54C. How do I tell it's working?

**Prompt:**

- Use the same components on multiple pages.
- Verify that changing the component function updates every place where it is used.

#### Section 55: Display database records with htpy

##### 55A. What is the next concept I need to understand?

**Prompt:**

- Explain how information retrieved from SQLite can be displayed as HTML.
- Introduce the idea of looping through database records while generating elements.

##### 55B. What is the next thing I should build?

**Prompt:**

- Create a user table using htpy.
- Retrieve users from SQLite and generate one table row for each user.

##### 55C. How do I tell it's working?

**Prompt:**

- Compare the records in SQLite with the rows displayed in the browser.
- Verify that all records appear correctly.

#### Section 56: Forms using htpy

##### 56A. What is the next concept I need to understand?

**Prompt:**

- Explain how htpy can generate HTML forms.
- Review input fields, labels, form actions and submission methods.

##### 56B. What is the next thing I should build?

**Prompt:**

- Replace one existing HTML form with a form generated by htpy.
- Connect it to the existing FastAPI route.

##### 56C. How do I tell it's working?

**Prompt:**

Submit the form and verify that FastAPI receives the information and processes it correctly.

#### Section 57: Generating partial HTML

##### 57A. What is the next concept I need to understand?

**Prompt:**

- Explain the difference between a complete HTML page and a small HTML fragment.
- Explain why returning only part of a page can be useful.

##### 57B. What is the next thing I should build?

**Prompt:**

- Create a Python function that generates only the user list portion of our application.
- Create a FastAPI route that returns this fragment.

##### 57C. How do I tell it's working?

**Prompt:**

Inspect the response and verify that it contains only the user list rather than a complete page.

#### Section 58: Consolidate htpy

##### 58A. What is the next concept I need to understand?

**Prompt:**

- Review how htpy generates HTML and how it integrates with FastAPI.
- Explain its advantages and limitations.

##### 58B. What is the next thing I should build?

**Prompt:**

- Convert the remaining application pages to use htpy.
- Remove Jinja2 and unnecessary template files if any were introduced.

##### 58C. How do I tell it's working?

**Prompt:**

- Test every application page and verify that all HTML is generated correctly.
- Confirm that no Jinja2 dependency remains.

### Phase 7: Introducing Chota

**Objective:** Give the application a consistent appearance without a complicated CSS framework.

#### Section 59: What is Chota?

##### 59A. What is the next concept I need to understand?

**Prompt:**

- Introduce Chota as a lightweight CSS framework.
- Explain how a CSS framework provides predefined styles for common webpage elements.
- Compare Chota with writing all CSS ourselves and explain why we are choosing it instead of Tailwind.

##### 59B. What is the next thing I should build?

**Prompt:**

- Add Chota's stylesheet to our application.
- Explain how the browser loads CSS from a stylesheet.

##### 59C. How do I tell it's working?

**Prompt:**

- Display a basic page and verify that Chota's styles are being applied.
- Explain how to identify a missing stylesheet.

#### Section 60: Basic Chota styling

##### 60A. What is the next concept I need to understand?

**Prompt:**

- Explain how Chota styles common HTML elements.
- Introduce its basic typography, spacing and button styles.

##### 60B. What is the next thing I should build?

**Prompt:**

- Style our homepage using Chota.
- Apply basic styling to headings, paragraphs, links and buttons.

##### 60C. How do I tell it's working?

**Prompt:**

- Compare the page before and after Chota is applied.
- Verify that the styles load without additional build tools.

#### Section 61: Buttons and links

##### 61A. What is the next concept I need to understand?

**Prompt:**

- Explain how buttons and links differ.
- Introduce Chota's button styling and common button variations.

##### 61B. What is the next thing I should build?

**Prompt:**

Create a small button library using HTML generated by htpy and classes provided by Chota.

##### 61C. How do I tell it's working?

**Prompt:**

Display the buttons and verify their appearance, text and behaviour.

#### Section 62: Styling forms

##### 62A. What is the next concept I need to understand?

**Prompt:**

- Explain form styling and why consistent labels, inputs and buttons matter.
- Introduce Chota's form-related styles.

##### 62B. What is the next thing I should build?

**Prompt:**

- Style our registration and contact forms using Chota.
- Keep the HTML generation in htpy.

##### 62C. How do I tell it's working?

**Prompt:**

- Test the forms at desktop and mobile widths.
- Verify that labels and inputs remain readable.

#### Section 63: Layout and grid

##### 63A. What is the next concept I need to understand?

**Prompt:**

- Explain webpage layout and grid systems.
- Introduce Chota's layout utilities and responsive grid features.

##### 63B. What is the next thing I should build?

**Prompt:**

Create a basic application layout with a header, navigation and content area using Chota.

##### 63C. How do I tell it's working?

**Prompt:**

- View the layout at several screen widths.
- Verify that it remains readable and does not overflow.

#### Section 64: Navigation

##### 64A. What is the next concept I need to understand?

**Prompt:**

- Explain what application navigation is.
- Describe how users move between different pages.
- Explain the difference between navigation links and action buttons.

##### 64B. What is the next thing I should build?

**Prompt:**

- Create a simple navigation menu using htpy and Chota.
- Include links to the homepage, dashboard and records page.

##### 64C. How do I tell it's working?

**Prompt:**

Click every navigation link and verify that the correct page opens.

#### Section 65: Tables

##### 65A. What is the next concept I need to understand?

**Prompt:**

- Explain HTML tables and when they are useful.
- Introduce table headings, rows and cells.

##### 65B. What is the next thing I should build?

**Prompt:**

- Improve the appearance of our user table using Chota.
- Keep the table generated by htpy.

##### 65C. How do I tell it's working?

**Prompt:**

Verify that table headings and records are aligned and readable at different screen widths.

#### Section 66: Notifications and messages

##### 66A. What is the next concept I need to understand?

**Prompt:**

- Explain how applications communicate success, warnings and errors to users.
- Introduce the idea of notification messages.

##### 66B. What is the next thing I should build?

**Prompt:**

Create reusable notification components using htpy and Chota styles.

##### 66C. How do I tell it's working?

**Prompt:**

- Display examples of success, warning and error notifications.
- Verify that each is understandable and visually distinguishable.

#### Section 67: Accessibility and visual clarity

##### 67A. What is the next concept I need to understand?

**Prompt:**

- Introduce web accessibility.
- Explain why applications should be usable by people with different abilities and assistive technologies.

##### 67B. What is the next thing I should build?

**Prompt:**

- Review our forms, buttons, navigation and tables.
- Improve labels, contrast, keyboard accessibility and page structure.

##### 67C. How do I tell it's working?

**Prompt:**

- Test navigation using only the keyboard.
- Verify that forms have labels and that important controls can receive keyboard focus.

#### Section 68: Consolidate Chota

##### 68A. What is the next concept I need to understand?

**Prompt:**

- Review how Chota provides styling and how it works with htpy.
- Explain which styling responsibilities belong to Chota and which belong to our own CSS.

##### 68B. What is the next thing I should build?

**Prompt:**

- Apply consistent styling to every application page.
- Remove unnecessary custom CSS and any unused styling dependencies.

##### 68C. How do I tell it's working?

**Prompt:**

- Review all pages for consistency.
- Verify that no Tailwind dependency or unnecessary frontend build system has been introduced.

### Phase 8: Introducing HTMX

**Objective:** Make the application interactive using server-generated HTML.

#### Section 69: What is HTMX?

##### 69A. What is the next concept I need to understand?

**Prompt:**

- Introduce HTMX.
- Explain how it allows HTML elements to send requests to the server and update part of a webpage.
- Explain how this differs from a normal page reload.

##### 69B. What is the next thing I should build?

**Prompt:**

- Create a simple HTMX demonstration in our application.
- Use a button to request information from FastAPI and display the response.

##### 69C. How do I tell it's working?

**Prompt:**

Click the button and verify that the requested content appears without a full-page reload.

#### Section 70: Adding HTMX

##### 70A. What is the next concept I need to understand?

**Prompt:**

- Explain how the browser loads and uses the HTMX library.
- Explain what an HTML attribute is and how HTMX uses attributes to describe requests.

##### 70B. What is the next thing I should build?

**Prompt:**

- Add HTMX to our common page layout.
- Create a basic demonstration element using it.

##### 70C. How do I tell it's working?

**Prompt:**

Inspect the browser network activity and verify that the HTMX request reaches FastAPI.

#### Section 71: Server-driven buttons

##### 71A. What is the next concept I need to understand?

**Prompt:**

- Explain how an HTML button can trigger a server request using HTMX.
- Introduce the idea of a response target.

##### 71B. What is the next thing I should build?

**Prompt:**

- Create a button that requests a small HTML fragment from FastAPI.
- Generate the fragment using htpy.

##### 71C. How do I tell it's working?

**Prompt:**

Click the button and verify that the response is inserted into the intended part of the page.

#### Section 72: Understanding HTMX attributes

##### 72A. What is the next concept I need to understand?

**Prompt:**

- Explain the HTMX attributes hx-get, hx-post, hx-target and hx-swap.
- Show what each one does.

##### 72B. What is the next thing I should build?

**Prompt:**

- Create four small examples demonstrating these attributes.
- Explain the HTML and FastAPI code.

##### 72C. How do I tell it's working?

**Prompt:**

Test each example separately and verify that the correct request is sent and the correct content is updated.

#### Section 73: HTMX forms

##### 73A. What is the next concept I need to understand?

**Prompt:**

- Explain how HTMX changes the way forms are submitted.
- Explain how the browser can send form data and receive an HTML response without reloading the whole page.

##### 73B. What is the next thing I should build?

**Prompt:**

- Modify our user registration form to submit through HTMX.
- Generate the server response using htpy.

##### 73C. How do I tell it's working?

**Prompt:**

Submit the form and verify that the new user appears without a complete page reload.

#### Section 74: HTMX validation feedback

##### 74A. What is the next concept I need to understand?

**Prompt:**

- Explain how server-side validation results can be returned as HTML.
- Explain why validation must happen on the server even when the browser performs its own checks.

##### 74B. What is the next thing I should build?

**Prompt:**

- Modify the registration form to display validation messages using HTMX.
- Use FastAPI for validation and htpy to generate the messages.

##### 74C. How do I tell it's working?

**Prompt:**

- Submit invalid information.
- Verify that useful error messages appear and that invalid records are not saved.

#### Section 75: Dynamic search

##### 75A. What is the next concept I need to understand?

**Prompt:**

- Explain how dynamic search works.
- Introduce the idea of sending search text to the server and returning matching records.

##### 75B. What is the next thing I should build?

**Prompt:**

- Create a search field for our user list.
- Use HTMX to send search requests to FastAPI.
- Retrieve matching records from SQLite and generate the results using htpy.

##### 75C. How do I tell it's working?

**Prompt:**

- Search for existing names, partial names and names that do not exist.
- Verify that results update correctly.

#### Section 76: Pagination

##### 76A. What is the next concept I need to understand?

**Prompt:**

- Explain pagination.
- Describe why applications divide large collections of records into smaller pages.

##### 76B. What is the next thing I should build?

**Prompt:**

- Create pagination for the user list.
- Use HTMX to request the next page and update the displayed records.

##### 76C. How do I tell it's working?

**Prompt:**

- Create enough sample records to fill multiple pages.
- Verify that moving between pages displays the correct records without a full-page reload.

#### Section 77: Inline editing

##### 77A. What is the next concept I need to understand?

**Prompt:**

- Explain inline editing.
- Describe how an application can allow someone to edit a record directly within a table or list.

##### 77B. What is the next thing I should build?

**Prompt:**

- Allow a user record to be edited directly in our table.
- Use HTMX to display an editing form and submit the changes.

##### 77C. How do I tell it's working?

**Prompt:**

Edit a record and verify that the new information appears in the table and persists in SQLite.

#### Section 78: Consolidate HTMX

##### 78A. What is the next concept I need to understand?

**Prompt:**

- Review the role of HTMX.
- Explain when we should use HTMX and when a normal page request is simpler.

##### 78B. What is the next thing I should build?

**Prompt:**

- Review the application and implement any remaining useful server-driven interactions.
- Avoid adding unnecessary AJAX or JavaScript code.

##### 78C. How do I tell it's working?

**Prompt:**

- Test forms, search, pagination and inline editing.
- Verify that every HTMX endpoint returns the correct HTML fragment.

### Phase 9: Introducing Alpine.js

**Objective:** Add small interactive features that do not require a server request.

#### Section 79: What is Alpine.js?

##### 79A. What is the next concept I need to understand?

**Prompt:**

- Introduce Alpine.js.
- Explain that it adds small interactive behaviours directly to HTML.
- Explain the difference between HTMX, which communicates with the server, and Alpine.js, which manages local browser interactions.

##### 79B. What is the next thing I should build?

**Prompt:**

Create a small Alpine.js example that opens and closes a message when a button is clicked.

##### 79C. How do I tell it's working?

**Prompt:**

- Open the page and test the button.
- Verify that the message appears and disappears without a server request.

#### Section 80: Adding Alpine.js

##### 80A. What is the next concept I need to understand?

**Prompt:**

- Explain how Alpine.js is loaded in the browser.
- Introduce its basic declarative HTML attributes.

##### 80B. What is the next thing I should build?

**Prompt:**

- Add Alpine.js to our common application layout.
- Create a simple interactive component.

##### 80C. How do I tell it's working?

**Prompt:**

- Verify that the component responds to user actions.
- Check the browser console for errors.

#### Section 81: Dropdown menus

##### 81A. What is the next concept I need to understand?

**Prompt:**

- Explain how dropdown menus work.
- Introduce the idea of an open or closed state.

##### 81B. What is the next thing I should build?

**Prompt:**

- Create a dropdown menu using Alpine.js and Chota.
- Allow the menu to open and close.

##### 81C. How do I tell it's working?

**Prompt:**

- Click the menu button several times.
- Verify that the menu opens and closes correctly and can be operated using the keyboard.

#### Section 82: Modal dialogs

##### 82A. What is the next concept I need to understand?

**Prompt:**

- Explain what a modal dialog is and when applications use one.
- Explain the importance of keyboard focus and accessible controls.

##### 82B. What is the next thing I should build?

**Prompt:**

- Create a modal dialog using Alpine.js.
- Allow the user to open and close it.

##### 82C. How do I tell it's working?

**Prompt:**

Verify that the modal opens and closes, and that keyboard users can interact with it appropriately.

#### Section 83: Tabs and accordions

##### 83A. What is the next concept I need to understand?

**Prompt:**

- Explain tabs and accordions.
- Describe how they organize information without displaying everything simultaneously.

##### 83B. What is the next thing I should build?

**Prompt:**

Create a tab interface and an expandable accordion using Alpine.js.

##### 83C. How do I tell it's working?

**Prompt:**

- Select each tab and expand and collapse each section.
- Verify that the correct content is displayed.

#### Section 84: Confirmation dialogs

##### 84A. What is the next concept I need to understand?

**Prompt:**

- Explain why applications ask users to confirm destructive actions such as deleting records.
- Explain the difference between showing a dialog and performing the deletion.

##### 84B. What is the next thing I should build?

**Prompt:**

- Add a delete confirmation dialog to our records table.
- Use Alpine.js to control the dialog and HTMX to send the deletion request.

##### 84C. How do I tell it's working?

**Prompt:**

- Test cancelling and confirming deletion.
- Verify that cancelling leaves the record unchanged and confirming removes it from SQLite.

#### Section 85: Browser-side state

##### 85A. What is the next concept I need to understand?

**Prompt:**

- Explain what application state means.
- Distinguish between temporary browser state, information on the server and permanent database information.

##### 85B. What is the next thing I should build?

**Prompt:**

- Create a small Alpine.js component that remembers whether a panel is open.
- Explain why this temporary state does not need to be saved to SQLite.

##### 85C. How do I tell it's working?

**Prompt:**

Interact with the component and verify that its display changes without sending a server request.

#### Section 86: Improve frontend interactions

##### 86A. What is the next concept I need to understand?

**Prompt:**

- Review the types of interactions appropriate for Alpine.js.
- Explain why simple browser interactions should not automatically involve the server.

##### 86B. What is the next thing I should build?

**Prompt:**

- Review our application and improve dropdowns, dialogs and small interface interactions.
- Only add Alpine.js where it genuinely improves usability.

##### 86C. How do I tell it's working?

**Prompt:**

Test each interaction and verify that unnecessary server requests are not being made.

#### Section 87: Understand frontend responsibilities

##### 87A. What is the next concept I need to understand?

**Prompt:**

- Explain the responsibilities of HTML, htpy, Chota, HTMX and Alpine.js.
- Give examples of when each should be used.

##### 87B. What is the next thing I should build?

**Prompt:**

- Review the frontend code and organize it according to these responsibilities.
- Avoid duplicating functionality.

##### 87C. How do I tell it's working?

**Prompt:**

Demonstrate that a typical form submission uses HTMX, a dropdown uses Alpine.js and the HTML is generated by htpy.

#### Section 88: Complete the interactive application

##### 88A. What is the next concept I need to understand?

**Prompt:**

- Review how all the frontend technologies work together.
- Explain the complete flow from browser interaction to server response.

##### 88B. What is the next thing I should build?

**Prompt:**

- Complete the application's interactive features.
- Ensure forms, search, pagination, editing, menus and dialogs work together.

##### 88C. How do I tell it's working?

**Prompt:**

- Run a complete interactive application test.
- Identify any unfinished or broken functionality before moving on.

### Phase 10: Security, testing and deployment

**Objective:** Make the application safe, testable and available to users.

#### Section 89: Understanding authentication

##### 89A. What is the next concept I need to understand?

**Prompt:**

- Explain authentication.
- Introduce user accounts, login credentials and identity verification.
- Explain the difference between authentication and authorization.

##### 89B. What is the next thing I should build?

**Prompt:**

- Design the registration and login workflow for our application.
- Identify the information required and the screens involved.
- Do not implement password handling yet.

##### 89C. How do I tell it's working?

**Prompt:**

Walk through the proposed login process and identify the expected outcomes for valid and invalid credentials.

#### Section 90: Secure registration and login

##### 90A. What is the next concept I need to understand?

**Prompt:**

- Explain password hashing.
- Explain why applications must not store readable passwords.
- Introduce a reputable password-hashing library and explain the difference between hashing and encryption.

##### 90B. What is the next thing I should build?

**Prompt:**

- Implement registration and login.
- Store user accounts in SQLite and store only securely hashed passwords.
- Use our existing FastAPI and htpy architecture.

##### 90C. How do I tell it's working?

**Prompt:**

- Test registration, successful login, incorrect passwords and duplicate email addresses.
- Verify that passwords are never stored in readable form.

#### Section 91: Sessions and permissions

##### 91A. What is the next concept I need to understand?

**Prompt:**

- Explain how sessions allow applications to remember logged-in users.
- Introduce session cookies and basic permissions.
- Explain how authentication differs from authorization.

##### 91B. What is the next thing I should build?

**Prompt:**

- Implement secure session handling.
- Protect private application pages and create a basic distinction between ordinary users and administrators.

##### 91C. How do I tell it's working?

**Prompt:**

- Test access while logged out, logged in as an ordinary user and logged in as an administrator.
- Verify that permissions are enforced by the backend.

#### Section 92: Web application security

##### 92A. What is the next concept I need to understand?

**Prompt:**

- Explain common web application security risks.
- Introduce SQL injection, cross-site scripting, cross-site request forgery, weak passwords and insecure cookies.
- Use plain-English examples.

##### 92B. What is the next thing I should build?

**Prompt:**

- Review our application and implement appropriate protections.
- Check parameterized SQL, safe HTML generation, CSRF protection, session settings and password handling.
- Explain every security change.

##### 92C. How do I tell it's working?

**Prompt:**

- Create a security testing checklist.
- Verify that user input is handled safely, unauthorized users cannot access private pages and state-changing requests have CSRF protection.

#### Section 93: Introduction to pytest

##### 93A. What is the next concept I need to understand?

**Prompt:**

- Introduce pytest.
- Explain what automated testing is and why developers use tests.
- Introduce test functions, assertions and test results.

##### 93B. What is the next thing I should build?

**Prompt:**

- Install pytest and create a simple test for one of our Python functions.
- Explain the test and the assertion.

##### 93C. How do I tell it's working?

**Prompt:**

Run pytest and explain how to interpret passed and failed tests.

#### Section 94: Testing the application

##### 94A. What is the next concept I need to understand?

**Prompt:**

- Explain the difference between unit tests and integration tests.
- Explain which parts of our application each type should check.
- Explain why tests should be able to run repeatedly against a known temporary database.
- Do not introduce HTTP clients or browser automation yet.

##### 94B. What is the next thing I should build?

**Prompt:**

- Create tests for:
  - Database operations.
  - Input validation functions.
  - Password hashing and verification functions.
  - Record creation, editing and deletion at the database level.
- Use a separate temporary SQLite database for tests.
- Make each test create the data it needs and start from a known state.

##### 94C. How do I tell it's working?

**Prompt:**

- Run the complete test suite.
- Explain every failure and help me fix it before continuing.

#### Section 95: Testing client-server interactions

##### 95A. What is the next concept I need to understand?

**Prompt:**

- Explain what a client-server interaction is in our application: a client sends an HTTP request, FastAPI runs the route, the route uses SQLite, and the server sends a response.
- Explain why testing a Python function directly does not prove that the route, form handling, validation, database access and response work together.
- Introduce a test client: a Python object that sends HTTP requests to our application and returns the response without using a real browser.
- Explain requests, responses, status codes, response bodies and redirects in plain English.
- Explain why client-server tests should use a temporary database and a known starting state.
- Explain what these tests can catch (route paths, HTTP methods, form field names, validation, status codes and database changes) and what they cannot catch (JavaScript, HTMX updates, Alpine.js behaviour and visual appearance).
- Do not introduce browser automation yet.

**Example answer:**

A unit test can prove that our email-checking function rejects a malformed address. It cannot prove that submitting the registration form actually saves a user. A client-server test sends the same request the browser would send, then checks the response and the database, so it tests the route and all the code behind it together.

##### 95B. What is the next thing I should build?

**Prompt:**

- Use FastAPI's test client, which is built on the httpx library, to send requests to the application from pytest.
- Create a fixture in `tests/conftest.py` that:
  - Creates a temporary SQLite database with the application's schema.
  - Points the application at that database.
  - Provides a test client.
  - Provides the database connection so tests can check what was stored.
  - Removes the temporary database when the test finishes.
- Write tests that:
  - Request the homepage and check the status code and a known heading.
  - Submit the registration form with valid information and check that the response is successful and the record exists in the temporary database.
  - Submit invalid information and check that an error is reported and no record is saved.
  - Request the user list and check that a known record appears in the response.
  - Request an HTMX fragment endpoint and check that the response contains the fragment rather than a complete page.
- Explain `client.get` and `client.post`, how form data is passed, and how redirects are followed or checked.
- Explain why each test should create the data it needs instead of depending on tests that ran earlier.

**Example answer:**

```python
def test_register_saves_user(client, temp_db):
    response = client.post(
        "/register",
        data={"name": "Harper", "email": "harper@example.com"},
    )
    assert response.status_code in (200, 303)

    rows = temp_db.execute(
        "SELECT name FROM users WHERE email = ?",
        ("harper@example.com",),
    ).fetchall()
    assert len(rows) == 1
```

`client` and `temp_db` are pytest fixtures defined in `tests/conftest.py`.

##### 95C. How do I tell it's working?

**Prompt:**

- Run the client-server tests with pytest and explain how to read passed and failed results.
- Explain the expected result for each test.
- Help me diagnose common failures:
  - A 404 means the route path or HTTP method is wrong.
  - A 422 means the form field names or expected data types do not match.
  - A 500 means the application raised an error; read the traceback.
  - A database error means the temporary database was not created or the application is still using the real database.
  - A test that passes alone but fails with others probably depends on shared state.
- Confirm that every route works through HTTP before adding browser tests.

**Example answer:**

All tests should pass and the real `database/app.db` should be unchanged. If a test fails with 422, compare the field names in the form with the parameter names in the FastAPI route.

#### Section 96: Driving the browser from Python with Playwright

##### 96A. What is the next concept I need to understand?

**Prompt:**

- Explain browser automation: a Python program controls a real browser, which sends real requests to our running FastAPI application and runs the page's HTML, CSS, HTMX and Alpine.js.
- Introduce Playwright, a modern, widely used browser automation library with a Python API. Explain that it can drive Chromium, Firefox and WebKit.
- Explain the difference between the HTTP tests from the previous section and browser tests: HTTP tests never run JavaScript; browser tests see what a user sees.
- Introduce browser, page, locator, action, expectation, headless mode and auto-waiting.
- Explain why browser tests are slower and more fragile than HTTP tests, and why they should be reserved for behaviour that only a browser can verify: HTMX updates, Alpine.js interactions, JavaScript errors and visible layout.
- Explain why waiting for a condition is better than sleeping for a fixed number of seconds.
- Explain that the application server must be running while the browser tests run.

**Example answer:**

An HTTP test can confirm that the search route returns the correct HTML fragment. A browser test can confirm that typing in the search box actually replaces the table rows without reloading the page. The browser test is the only one that proves HTMX and Alpine.js are working.

##### 96B. What is the next thing I should build?

**Prompt:**

- Install Playwright and its pytest plugin, and install the Chromium browser.
- Start the FastAPI application on a known local port in a separate terminal.
- Create a test file that uses Playwright's `page` fixture.
- Write tests that:
  - Open the homepage and check that the main heading is visible and the response status is 200.
  - Fill in and submit the registration form, then check that the new user appears in the page without a full reload.
  - Use the search box and check that the displayed rows update.
  - Open and close an Alpine.js dropdown or modal.
  - Check that the browser console reports no JavaScript errors.
- Use Playwright locators such as `get_by_role`, `get_by_label` and `get_by_text`, and auto-waiting expectations instead of fixed sleeps.
- Add a screenshot or trace on failure so a failed test shows what the browser saw.
- Explain every new import, fixture and command.

**Example answer:**

```python
from playwright.sync_api import expect

BASE_URL = "http://127.0.0.1:8000"

def test_home_page(page):
    response = page.goto(BASE_URL + "/")
    assert response.status == 200
    expect(page.get_by_role("heading", level=1)).to_be_visible()

def test_registration_adds_row(page):
    page.goto(BASE_URL + "/register")
    page.get_by_label("Name").fill("Harper")
    page.get_by_label("Email").fill("harper@example.com")
    page.get_by_role("button", name="Register").click()
    expect(page.get_by_text("harper@example.com")).to_be_visible()
```

`expect(...).to_be_visible()` waits automatically, so the test does not need `time.sleep`.

##### 96C. How do I tell it's working?

**Prompt:**

- Run the browser tests headless and with a visible browser (`--headed`) so I can watch what happens.
- Explain the expected result of each test.
- Help me diagnose common failures:
  - "Executable doesn't exist" means the browser was not installed.
  - A connection error means the FastAPI server is not running or the port is wrong.
  - A timeout usually means the locator is wrong or the page did not update as expected.
  - A stale element or wrong text usually means the test is reading the page before the server response has been applied.
  - A test that passes alone but fails with others probably shares database state or uses a fixed port.
- Open the trace viewer or a screenshot to inspect a failure.
- Explain the difference between a real application bug and a timing problem in the test.
- Confirm that the browser tests cover the interactions that HTTP tests cannot.

**Example answer:**

The browser should open, the tests should pass without extra pauses, and the trace should show the same steps a user would take. If a test times out on the search box, check that the search input has the label the test is looking for.

#### Section 97: Understanding hosting

##### 97A. What is the next concept I need to understand?

**Prompt:**

- Explain web application hosting.
- Introduce servers, hosting providers, public addresses and deployment.
- Explain the difference between running an application on my computer and making it available to other people.

##### 97B. What is the next thing I should build?

**Prompt:**

- Research a beginner-friendly hosting option that supports Python and FastAPI.
- Explain the requirements and costs before recommending a deployment approach.
- Do not assume I understand server administration.

##### 97C. How do I tell it's working?

**Prompt:**

- Explain how to verify that a hosted application is accessible through its public address.
- Describe how to distinguish a successful deployment from a server error.

#### Section 98: Preparing for production

##### 98A. What is the next concept I need to understand?

**Prompt:**

- Explain the difference between development and production configuration.
- Introduce secret keys, environment variables, database file locations, logging and error handling.

##### 98B. What is the next thing I should build?

**Prompt:**

- Prepare our application for deployment.
- Review settings, static files, database locations, secure cookies and application startup.
- Do not introduce Docker or additional infrastructure unless it is required.

##### 98C. How do I tell it's working?

**Prompt:**

- Run the application using production-like settings.
- Verify that secrets are not exposed, errors are handled appropriately and the database is stored in the intended persistent location.

#### Section 99: Deployment and backups

##### 99A. What is the next concept I need to understand?

**Prompt:**

- Explain how deployment works and why a database backup is important.
- Explain SQLite's strengths and limitations, particularly around simultaneous writes and storage persistence on hosting services.

##### 99B. What is the next thing I should build?

**Prompt:**

- Guide me through deploying our application.
- Set up an appropriate persistent location for the SQLite database and document how to back it up and restore it.

##### 99C. How do I tell it's working?

**Prompt:**

- Test the public application.
- Create a record, restart or redeploy the application as appropriate, and verify that the record remains available.
- Test restoring a backup in a safe environment.

#### Section 100: Final review and documentation

##### 100A. What is the next concept I need to understand?

**Prompt:**

- Review the complete application architecture.
- Explain how every technology contributes to the final application.
- Identify the most important things I should understand to maintain the application independently.

##### 100B. What is the next thing I should build?

**Prompt:**

- Create comprehensive project documentation.
- Include:
  - Application purpose.
  - Technology choices.
  - Installation instructions.
  - Project structure.
  - Database structure.
  - How to run the application.
  - How to add functionality.
  - How to test it.
  - How to deploy it.
  - How to back it up.
- Write for a beginner.

##### 100C. How do I tell it's working?

**Prompt:**

- Perform a final acceptance review.
- Verify that:
  - The application starts correctly.
  - Users can register and log in.
  - Records can be created, viewed, edited and deleted.
  - Search and pagination work.
  - HTMX interactions work.
  - Alpine.js interactions work.
  - SQLite data persists.
  - Security protections are in place.
  - Automated tests pass.
  - Documentation is complete.
- Produce a final report showing completed features, known limitations and recommended future improvements.

## Part 3: Final technology choices and justifications

### Python

Python is our programming language.

It is readable, widely supported and suitable for learning and building web applications.

### FastAPI

FastAPI receives requests from the browser and executes the Python code that handles application functionality.

It is lightweight and does not force us to adopt an extensive collection of integrated framework features.

### SQLite

SQLite stores information in a local database file.

We deliberately avoid PostgreSQL because a separate database server introduces installation, configuration and administration responsibilities.

SQLite is suitable for learning and many small applications. Its write-concurrency and hosting-storage limitations must be considered when deploying.

### PyPika

PyPika constructs SQL queries.

Python's built-in sqlite3 library executes them.

This avoids a full ORM and keeps database operations visible.

We use parameterized SQL for user-supplied values. Query construction must never be confused with safe parameter binding.

### htpy

htpy generates HTML using Python.

It replaces Jinja2 and allows us to organize HTML into reusable Python functions.

### HTMX

HTMX allows the browser to request information from the server and update portions of a webpage.

It avoids the need for a separate frontend application.

### Alpine.js

Alpine.js handles small browser interactions such as dropdowns, dialogs and tabs.

It complements HTMX rather than replacing it.

### Chota

Chota provides basic CSS styling and layout utilities without requiring the complexity of a large utility-first framework.

### pytest

pytest allows us to automatically check that our application behaves correctly.

### Playwright

Playwright controls a real browser from Python.

It lets us test the parts of an application that only work in a browser: HTMX updates, Alpine.js interactions and JavaScript errors.

Its automatic waiting makes browser tests more reliable than tests that pause for a fixed number of seconds.

## Part 4: The final project structure

The project should remain simple.

```text
project/
├── app/
│   ├── main.py
│   ├── config.py
│   ├── database.py
│   ├── queries.py
│   ├── components.py
│   ├── pages.py
│   ├── routes/
│   │   ├── auth.py
│   │   ├── users.py
│   │   └── dashboard.py
│   └── static/
│       ├── css/
│       ├── js/
│       └── images/
├── database/
│   └── app.db
├── tests/
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

This is a suggested final structure, not something that must be created at the beginning. Files and folders should be introduced only when their purpose has been explained.

## Part 5: The AI tutor's permanent instructions

Use these instructions alongside every one of the 300 prompts.

### Teaching behaviour

- Teach before implementing.
- Introduce terminology before using it.
- Explain concepts in ordinary language.
- Use analogies and small examples.
- Never assume previous professional development experience.
- Never introduce a future technology prematurely.

### Development behaviour

- Work with the existing project.
- Preserve working code.
- Make small, understandable changes.
- Explain each new file.
- Explain each new dependency.
- Avoid unnecessary abstraction.
- Avoid introducing additional frameworks.
- Never change the agreed technology stack without asking.

### Testing behaviour

- Every feature must have a clear success criterion.
- Explain how to run the test.
- Explain the expected result.
- Diagnose failures before proceeding.
- Use automated tests where appropriate.
- Test at the level closest to the problem: unit tests for logic, HTTP tests for routes and browser tests for behaviour that requires JavaScript.
- Do not claim something works without verifying it.

### Progress tracking

**At the end of every completed section, maintain a short progress record containing:**

- Concepts learned.
- Features built.
- Tests completed.
- Files changed.
- Outstanding problems.
- The next section to complete.

This progress record should be retained in the project documentation so that a new AI conversation can continue the learning journey without losing context.

[alpine]: https://alpinejs.dev/
[chota]: https://jenil.github.io/chota/
[fastapi]: https://fastapi.tiangolo.com/
[htmx]: https://htmx.org/
[htpy]: https://htpy.dev/
[playwright]: https://playwright.dev/python/
[pypika]: https://pypika.readthedocs.io/
[pytest]: https://docs.pytest.org/en/stable/
[python]: https://www.python.org/
[sqlite]: https://sqlite.org/
