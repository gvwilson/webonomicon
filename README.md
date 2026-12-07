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

Every section contains three prompts. They must be completed in order.

### Prompt A: What is the next concept I need to understand?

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

### Prompt B: What is the next thing I should build?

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

### Prompt C: How do I tell it's working?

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

- Read the learner persona (Harper) and write for her.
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

## Phase 1: Understanding web applications

**Objective:** Understand the fundamental concepts behind a web application before writing code.

### Section 1: What is a web application?

<details>
<summary>
I want to build a web application with your assistance, but I am a beginner.
Explain what a web application is.
Introduce the difference between a website and a web application. Explain what a web browser, web server, user and application are.
Use an everyday example of an application that allows people to register, log in and manage information.
Explain every technical term in plain English. Do not write code yet.
</summary>

---

Welcome — we will take this slowly.

A **website** mainly presents information. Think of a shop window: the shop has decided in advance what you will see, and you can look but not change anything. A **web application** is more like the shop counter. You can ask for something, the person behind the counter looks it up or changes a record, and you get an answer back. The page on your screen is only the surface; behind it, information is being processed.

Four terms will come up constantly.

- A **user** is simply a person using the application.
- A **web browser** is the program on your computer — Chrome, Firefox, Safari or Edge — that asks for pages and displays them.
- A **web server** is a computer, or a program on a computer, that waits for those requests and sends back answers.
- An **application** is the set of rules and stored information that decides what the answer should be.

An everyday example is a neighborhood tool library. Someone registers with a name and email address, logs in, sees which tools are available, reserves a drill and later marks it returned. A plain website could show a list of tools, but it could not let each member change the shared list. That ability to act on stored information is what makes it an application.

When you register, the browser sends your details to the server. The server checks them, saves them and sends back a confirmation page. You will see that round trip many times in this course. We will not write any code yet; the next step is to sketch the screens.
</details>

<details>
<summary>
Help me sketch the basic structure of the application we intend to build.
Describe its main screens and what users will be able to do.
Do not write code. Create a simple written description of the application, including a homepage, login page, dashboard and records page.
</summary>

---

Our first version will have four screens. A **screen** here means one distinct page or view that the user can see.

- **Homepage**: explains what the application does and offers links to register or log in. A new visitor should understand the purpose in a few seconds.
- **Login**: contains an email field, a password field and a **Log in** button. If the details are wrong, it shows a clear message and lets the person try again.
- **Dashboard**: the first screen after a successful login. It summarizes the information the user cares about, such as a count of records and a short list of recent activity.
- **Records**: the main working screen. Users can view the list, add a record, open one record to edit it and delete a record they no longer need.

We will also need a **registration** screen, because a new person cannot log in until an account exists. It can look like the login screen, with a name field added. We will treat it as part of the login flow rather than as a fifth major area.

The user journey is simple: homepage → register or log in → dashboard → records. Navigation between screens will be consistent, so people always know how to get back.

Out of scope for now: password reset, email confirmation, search, multiple user roles and reporting. We can add those later once the basic four screens work. No code yet — this description is our map.
</details>

<details>
<summary>
Review the application description.
Give me a checklist to verify that I understand the difference between a website and a web application and can describe the purpose of each proposed screen.
Ask me a few beginner-friendly questions and correct any misunderstandings.
</summary>

---

Let us check understanding before moving on. Here is the checklist I will use. Tick each item only when you can explain it in your own words.

- [ ] I can say what a website is and what a web application is, and give one difference.
- [ ] I can point to the homepage, login, dashboard and records screens and say what each is for.
- [ ] I can name the user, the browser, the server and the application in my own example.
- [ ] I can explain where a new account is stored after registration.
- [ ] I can explain why the dashboard is part of the application rather than a separate website.

Now some beginner-friendly questions. Answer aloud or in writing; the act of explaining is the test.

1. **What is the difference between a website and a web application?** A good answer mentions that a website mainly presents information while an application lets people act on information — registering, logging in, adding and editing records.
2. **Which screen would someone use first?** A new visitor starts at the homepage; an existing user goes to login.
3. **What happens to the name and email after someone registers?** The browser sends them to the server, the server checks and stores them, and the server sends back a response.
4. **Is the dashboard a separate application?** No. It is one screen inside the same application, using the same stored information.

Common misunderstandings to correct: the browser is not the application; it only displays what the server sends. The server is not the database; it is the program that uses the database. A page that merely shows text is a website feature, not by itself an application.

When you can answer all five comfortably, this section is complete.
</details>

### Section 2: How the internet works

<details>
<summary>
Explain how information travels between a web browser and a web server.
Introduce URLs, HTTP, requests and responses.
Explain each term using an analogy.
Show a simple diagram of a browser requesting a webpage and receiving it from a server.
Do not introduce FastAPI or any programming framework yet.
</summary>

---

Let us follow one page request from beginning to end.

A **URL** (Uniform Resource Locator) is the address of something on the web, such as `https://example.com/users`. It tells the browser which server to contact and which resource on that server is wanted.

**HTTP** (HyperText Transfer Protocol) is the set of rules the browser and server use to talk. Think of it as the shared language at a restaurant: the customer orders, the kitchen responds, and both sides know what the words mean.

An **HTTP request** is the message the browser sends. It contains the URL, a **method** such as GET (give me something) or POST (here is something for you), and sometimes extra information called headers or a body.

An **HTTP response** is the server's reply. It contains a **status code** — 200 means success, 404 means not found — and usually a body, which is the content the browser should display.

Here is the simplest diagram:

```text
Browser                         Web server
   |                                |
   |  HTTP request (URL: /users)    |
   |------------------------------->|
   |                                |  look up the request
   |  HTTP response (200 + HTML)    |
   |<-------------------------------|
   |                                |
```

The sequence is:

1. You type a URL or click a link.
2. The browser turns the address into a request.
3. The request travels over the internet to the server.
4. The server decides what to send back.
5. The response travels back.
6. The browser displays the result.

We have not used any programming framework here; this is how the web works underneath every framework. Next we will draw the same picture for our own application.
</details>

<details>
<summary>
Help me create a simple diagram showing how someone opens our application in a browser.
Show the browser, internet connection, server and returned webpage.
Explain what each part does.
</summary>

---

Here is the path a person takes when they open our application.

```text
Person
  |
  v
Web browser  --->  Internet connection  --->  Web server
                                                    |
                                              our application
                                                    |
  ^                                                 v
  |----------- returned webpage --------------------|
```

**1. The person (user).** They type the application's address or click a link. They do not need to know where the server is.

**2. The web browser.** Chrome, Firefox, Safari or Edge. It reads the address, sends a request and renders the reply.

**3. The internet connection.** This is the road between browser and server. It carries request messages one way and response messages the other. You can think of the URL as the delivery address and the connection as the postal system.

**4. The web server.** A computer that is always reachable and waits for requests. It receives the request and passes it to our application.

**5. Our application.** The rules that decide what to do: show the homepage, check a login, list records.

**6. The returned webpage.** The server sends the page's content back to the browser. The browser then renders it.

The round trip is quick but not instant. The important idea is that the browser and server are separate: the browser asks, the server answers. No code yet — this diagram is the mental model we will use for every later section.
</details>

<details>
<summary>
Explain how I can observe requests and responses when visiting an ordinary website.
Show me how to use the browser's developer tools to inspect a webpage request and its response status.
</summary>

---

You can watch this conversation in any browser without any special software. Here is how.

1. Open an ordinary website in Chrome, Firefox, Safari or Edge.
2. Open the **developer tools**: right-click anywhere on the page and choose **Inspect** (or press F12, or Ctrl+Shift+I / Cmd+Option+I).
3. Click the **Network** tab.
4. Reload the page so the tab can record the exchange.
5. The list shows every request the page made. The first entry is usually the page itself.
6. Click that entry. The **Headers** pane shows the request URL and method at the top and the response status below it.
7. Open the **Response** tab to see the body the server returned.

A status code is a three-digit summary:

- **200** means the request succeeded.
- **301 or 302** means the browser was redirected to another address.
- **404** means the server could not find the address.
- **500** means the server tried but hit an error.

Do not worry about every column. You are looking for evidence: which request was sent, which status came back and what the response contained. If a page looks wrong, this tab tells you whether the browser got a good response or an error.

When you can find a 200 response and open its body, you have verified that you can observe the request-and-response cycle directly.
</details>

### Section 3: Introduction to HTML

<details>
<summary>
Introduce HTML (HyperText Markup Language).
Explain that HTML describes the structure and content of webpages.
Explain elements, tags, attributes and nesting using simple examples.
Introduce headings, paragraphs, links, buttons and forms.
Do not assume I know HTML terminology.
</summary>

---

**HTML** stands for **HyperText Markup Language**. It is not a programming language: it does not make decisions or calculate anything. It is a **markup** language, which means it labels pieces of content so the browser knows what they are.

The basic unit is an **element**. An element usually has an **opening tag**, some content and a **closing tag**:

```html
<p>This is a paragraph.</p>
```

`<p>` is the opening tag, `</p>` is the closing tag and the text between them is the content. The tag name tells the browser what kind of content this is.

Some elements carry extra information called **attributes**, written inside the opening tag:

```html
<a href="https://example.com">Visit the example site</a>
```

Here `<a>` means a link, and the `href` attribute gives the address the link should go to. Attributes are always written as `name="value"`.

Elements can be **nested**: one element can contain another. In the next section's page, the `<body>` element will contain a heading, paragraphs, a link and a button. The outer element is the parent; the inner ones are children. Correct nesting means every opened tag is closed in the right order.

Common elements we will use:

- **Headings** `<h1>` through `<h6>` for titles, with `<h1>` the most important.
- **Paragraphs** `<p>` for ordinary text.
- **Links** `<a>` for moving to another address.
- **Buttons** `<button>` for actions.
- **Forms** `<form>` for collecting input from the user.

HTML describes structure and meaning. We will add appearance and behaviour in later sections; for now, HTML is the skeleton.
</details>

<details>
<summary>
Help me create my first HTML page.
Create a file called index.html containing a page title, a main heading, two paragraphs, a link and a button.
Explain every line of code.
</summary>

---

Create a new file called `index.html` in your project folder and enter this complete page:

```html
<!doctype html>
<html>
<head>
    <title>My First Application</title>
</head>
<body>
    <h1>Welcome</h1>
    <p>This is my first webpage.</p>
    <p>Soon it will hold a real application.</p>
    <a href="#">Learn more</a>
    <button>Click me</button>
</body>
</html>
```

Every line has a job:

- `<!doctype html>` tells the browser to use modern HTML rules. It is not a tag that appears on the page.
- `<html>` is the root element; everything else sits inside it.
- `<head>` holds information about the page rather than visible content.
- `<title>My First Application</title>` sets the text shown in the browser tab or window title.
- `</head>` closes the head section.
- `<body>` holds everything the visitor sees.
- `<h1>Welcome</h1>` is the main heading. Use one `h1` per page.
- The two `<p>` elements are paragraphs. The prompt asked for two.
- `<a href="#">Learn more</a>` is a link. `#` is a placeholder that points to the top of the current page; later we will replace it with a real address.
- `<button>Click me</button>` creates a button. It will do nothing yet because we have not added any behaviour.
- `</body>` and `</html>` close the body and the document.

Save the file. The indentation is for humans; the browser does not require it, but consistent indentation makes errors easier to spot.
</details>

<details>
<summary>
Show me how to open the HTML file in my browser.
Explain what I should see and how to diagnose problems if the page does not display correctly.
</summary>

---

Open the file in your browser in one of these ways:

1. Find `index.html` in Finder or File Explorer and double-click it.
2. Or open the browser and press Ctrl+O (Cmd+O on macOS), then choose the file.
3. Or drag the file onto an open browser window.

You should see:

- The browser tab reads **My First Application**.
- A large heading reads **Welcome**.
- Two separate paragraphs.
- An underlined link reading **Learn more**.
- A button reading **Click me**.

You should **not** see the tags `<h1>` or `<p>` as ordinary text. If you do, the browser is showing the file as plain text, not as HTML.

If something is wrong, check these in order:

- **The filename extension.** It must be `.html`, not `.txt` or `.html.txt`. Your operating system may hide extensions.
- **The folder.** Make sure you opened the file you edited, not a copy in another folder.
- **Unclosed tags.** A missing `</p>` or `</body>` can make the page look strange. Browsers are forgiving, but they guess.
- **The address bar.** It should start with `file:///` when you open a local file.
- **View the source.** Right-click and choose **View Page Source** to confirm what the browser received.

The link does nothing because `#` is a placeholder. The button does nothing because no behaviour has been attached yet. Both are expected at this stage.
</details>

### Section 4: Introduction to CSS

<details>
<summary>
Introduce CSS (Cascading Style Sheets).
Explain that CSS controls the appearance of HTML.
Introduce selectors, properties and values.
Explain colours, fonts, backgrounds, borders and spacing.
Use examples that build on our existing HTML page.
</summary>

---

**CSS** stands for **Cascading Style Sheets**. HTML describes what the pieces of a page are; CSS describes how they should look. CSS controls colour, font, spacing, borders, backgrounds, size and position.

A CSS **rule** has two parts:

```css
h1 {
    color: blue;
}
```

- `h1` is the **selector**: it says which HTML elements the rule applies to.
- `color` is a **property**: the aspect being changed.
- `blue` is the **value**: what to set it to.
- The braces `{ }` group the declarations, and each declaration ends with a semicolon.

There are three common kinds of selector:

- **Element selector**: `p` selects every paragraph.
- **Class selector**: `.notice` selects every element with `class="notice"`. Classes let us style a group that is not tied to one element type.
- **ID selector**: `#main-heading` selects the single element with `id="main-heading"`. An ID should be unique on a page.

"Cascading" refers to the way the browser combines rules: more specific rules win, and later rules can override earlier ones.

Useful properties, using our HTML page as the example:

- **Colour**: `color: blue;` changes text colour; `background-color: #f5f5f5;` changes the background.
- **Fonts**: `font-family: Arial, sans-serif;` lists a preferred font and fallbacks.
- **Borders**: `border: 2px solid black;` sets width, style and colour.
- **Spacing**: `margin` is space outside an element; `padding` is space inside it. Think of a framed picture: the frame is the border, the mat around the picture is padding and the wall space between frames is margin.

We will attach a stylesheet to the existing `index.html` next.
</details>

<details>
<summary>
Add a CSS file called style.css to our project.
Use it to change the colours, fonts, spacing and appearance of the existing HTML page.
Explain how the HTML file connects to the CSS file.
</summary>

---

First connect the stylesheet to the page. Add this line inside the `<head>` element of `index.html`, after the `<title>` line:

```html
<link rel="stylesheet" href="style.css">
```

- `<link>` tells the browser another file is related to this page.
- `rel="stylesheet"` says the relationship is a stylesheet.
- `href="style.css"` gives the file's location. Because both files are in the same folder, the filename alone is enough.

Now create `style.css` in the same folder:

```css
body {
    font-family: Arial, Helvetica, sans-serif;
    margin: 30px;
    background-color: #f7f7f2;
    color: #222222;
}

h1 {
    color: blue;
    border-bottom: 3px solid blue;
    padding-bottom: 8px;
}

p {
    line-height: 1.5;
    margin-bottom: 16px;
}

a {
    color: darkgreen;
}

button {
    background-color: blue;
    color: white;
    border: none;
    padding: 10px 16px;
    border-radius: 4px;
}
```

What each rule does:

- `body` sets the font for the whole page (children inherit it), adds breathing room around the content, gives a warm off-white background and makes the text dark grey rather than pure black.
- `h1` makes the heading blue and adds a line underneath it to separate it from the text.
- `p` increases the space between lines and leaves a gap below each paragraph, which is easier to read.
- `a` colours links dark green so they fit the page.
- `button` gives the button a blue background, white text, no border, comfortable padding and slightly rounded corners.

Save both files and reload the page. The HTML has not changed its meaning; CSS has changed its appearance.
</details>

<details>
<summary>
Show me how to verify that the CSS file is loading.
Explain how to use the browser's developer tools to inspect an element and identify styling problems.
</summary>

---

First do the visual check: the heading should be blue with a line below it, paragraphs should be comfortably spaced and the button should be blue with white text.

Then verify with the developer tools:

1. Right-click the heading and choose **Inspect**.
2. The **Elements** panel highlights the `<h1>` element.
3. The **Styles** panel shows the CSS rules that apply, including your `h1` rule from `style.css`.
4. You can temporarily tick or untick a declaration to see its effect. This changes only your browser view, not the file.
5. Open the **Network** tab and reload. Look for `style.css`; its status should be **200**. A **404** means the browser could not find it.

If the styles do not appear, check:

- **Path and filename.** `style.css` must be spelled exactly, including case, and be in the same folder as `index.html` unless `href` includes another path.
- **Placement.** The `<link>` belongs inside `<head>`.
- **Syntax.** A missing semicolon or brace can stop that rule from applying. The Styles panel often shows a warning.
- **Selector mismatch.** `h1` styles headings; `.title` styles elements with `class="title"`. They are not interchangeable.
- **Cache.** A hard reload (Ctrl+Shift+R or Cmd+Shift+R) forces the browser to fetch the files again.
- **Specificity.** If another rule is more specific, the browser may prefer it. The Styles panel shows crossed-out declarations.

When the heading is blue and the Network tab shows `style.css` with status 200, the connection is proven.
</details>

### Section 5: Responsive web design

<details>
<summary>
Explain responsive web design.
Explain why a webpage must adapt to different screen sizes.
Introduce viewport settings, flexible widths and CSS media queries.
Use examples suitable for a beginner.
</summary>

---

**Responsive web design** means building a page so it adapts to the space available. The same HTML can look comfortable on a wide desktop, a tablet and a narrow phone without a separate website for each.

Why it matters: screens differ in width, orientation and pixel density. A layout that is fine at 1200 pixels can force sideways scrolling at 375 pixels. Sideways scrolling on a phone feels broken, and tiny text is hard to read.

Three tools make responsiveness practical.

**1. The viewport setting.** Add this line inside `<head>`:

```html
<meta name="viewport" content="width=device-width, initial-scale=1">
```

It tells a mobile browser to use the device's actual width rather than pretending to be a wide desktop screen. Without it, phones often shrink the whole page.

**2. Flexible widths.** Instead of fixed pixel widths, use percentages or limits. `width: 100%; max-width: 700px;` means "fill the available space, but do not grow past 700 pixels." Content can then shrink on small screens. The same idea applies to images: `max-width: 100%;` prevents an image from overflowing its container.

**3. Media queries.** A media query applies CSS only when a condition is true:

```css
@media (max-width: 600px) {
    body {
        margin: 12px;
    }
}
```

This says: when the screen is 600 pixels wide or narrower, use a smaller margin. The page keeps its normal styles above that width.

Think of water poured into different containers: the water takes the shape of the container. Responsive design gives the content rules for adapting rather than one fixed shape.
</details>

<details>
<summary>
Modify our existing webpage so that it works on desktop and mobile.
Use a flexible layout and a simple CSS media query.
Explain every change.
</summary>

---

Wrap the page content in a container so we have one element to control. In `index.html`, change the body to:

```html
<body>
    <main class="container">
        <h1>Welcome</h1>
        <p>This is my first webpage.</p>
        <p>Soon it will hold a real application.</p>
        <a href="#">Learn more</a>
        <button>Click me</button>
    </main>
</body>
```

`<main>` marks the main content, and `class="container"` gives us a styling hook.

Add these rules to `style.css`:

```css
.container {
    width: 100%;
    max-width: 700px;
    margin: 0 auto;
    padding: 0 16px;
}

@media (max-width: 600px) {
    body {
        margin: 12px;
    }

    h1 {
        font-size: 1.6rem;
    }

    button {
        width: 100%;
    }
}
```

What changed and why:

- `width: 100%` lets the container use the available width instead of a fixed size.
- `max-width: 700px` stops lines from becoming uncomfortably long on a desktop.
- `margin: 0 auto` centers the container horizontally.
- `padding: 0 16px` keeps text away from the screen edges on a phone.
- The media query activates only at 600 pixels or narrower.
- Inside it, `body { margin: 12px; }` reduces outer spacing so the small screen is not wasted.
- `h1 { font-size: 1.6rem; }` shrinks the heading; `rem` is relative to the browser's base font size.
- `button { width: 100%; }` makes the button easy to tap with a thumb.

Save and reload, then resize the window. The content should reflow rather than overflow.
</details>

<details>
<summary>
Show me how to test the page at different screen widths using browser developer tools.
Explain what successful responsive behaviour looks like.
</summary>

---

Open the page, then open the developer tools and turn on the device toolbar: press Ctrl+Shift+M (Cmd+Shift+M on macOS), or click the phone/tablet icon.

You can now:

1. Choose a preset device such as iPhone or iPad.
2. Drag the edges of the simulated screen to any width.
3. Type a width directly, for example 320, 375, 768 or 1200 pixels.

Test at these widths and check the following:

- **320–400 pixels:** text is still readable; the button is easy to tap; no horizontal scrollbar.
- **Around 600 pixels:** the media query starts or stops applying; the layout should change smoothly, not jump into a broken state.
- **700–1200 pixels:** the container stays centered and lines do not stretch across the whole screen.

Successful responsive behaviour means:

- Nothing important is cut off.
- The page does not scroll sideways.
- Text remains large enough to read without zooming.
- Buttons and links are large enough to tap.
- Content stays in a sensible order.

If something overflows, use the Elements panel to find the element with a fixed width or an image wider than its container. Also confirm the viewport `<meta>` line is present in `<head>`. Test in both portrait and landscape orientation. When all of these checks pass at several widths, the page is responsive enough for this stage.
</details>

### Section 6: Introduction to JavaScript

<details>
<summary>
Introduce JavaScript.
Explain how it allows webpages to respond to user actions.
Introduce events, functions, variables and simple browser interactions.
Explain how JavaScript differs from HTML and CSS.
</summary>

---

**JavaScript** is a programming language that runs inside the browser. HTML gives a page its structure, CSS gives it appearance and JavaScript gives it behaviour: responding to clicks, checking input, showing and hiding things and updating the page without reloading.

Four ideas are enough to start.

- **Variables** are named places to keep values. `let score = 0;` creates a variable called `score` and stores the number 0. If the value will not change, use `const`.
- **Functions** are reusable sets of instructions. You define one with a name and a block of code, then **call** it when needed:

```javascript
function greet() {
    alert("Hello!");
}
```

- **Events** are signals that something happened: a click, a key press, a page finishing loading. We attach a function to an event with `addEventListener`.
- **Browser interactions** are the things JavaScript can change: text, styles, visibility, form values and more.

A small example:

```javascript
const button = document.getElementById("greet-button");
button.addEventListener("click", greet);
```

This finds the element whose `id` is `greet-button`, then says: when it is clicked, call `greet`.

The division of labour is worth remembering. HTML is the structure of a house, CSS is the paint and decoration, and JavaScript is the electricity: it makes things respond. A page works without JavaScript, but it cannot react to the user without it. We will build two small interactions next.
</details>

<details>
<summary>
Add a small JavaScript file to our existing webpage.
Create a button that displays a message when clicked.
Create another interaction that shows and hides a paragraph.
Explain every line.
</summary>

---

Add the following elements to `index.html`, inside `<body>` and above the closing `</body>` tag:

```html
<p id="secret" hidden>This paragraph can be shown and hidden.</p>
<button id="message-button">Show message</button>
<button id="toggle-button">Show paragraph</button>
<script src="script.js"></script>
```

Create `script.js` in the same folder:

```javascript
function showMessage() {
    alert("Hello!");
}

function toggleParagraph() {
    const paragraph = document.getElementById("secret");
    const button = document.getElementById("toggle-button");

    if (paragraph.hidden) {
        paragraph.hidden = false;
        button.textContent = "Hide paragraph";
    } else {
        paragraph.hidden = true;
        button.textContent = "Show paragraph";
    }
}

document.getElementById("message-button").addEventListener("click", showMessage);
document.getElementById("toggle-button").addEventListener("click", toggleParagraph);
```

How it works, line by line:

- `function showMessage()` defines a function. The name is ours; the parentheses hold inputs, and there are none here.
- `alert("Hello!")` asks the browser to show a small pop-up with that text. Execution pauses until the user dismisses it.
- `toggleParagraph` is the second function. `const paragraph = document.getElementById("secret")` finds the paragraph by its `id`.
- `const button = ...` finds the toggle button so we can change its label.
- `paragraph.hidden` is a true/false property. The HTML attribute `hidden` starts it as true.
- `if (paragraph.hidden)` runs the first block when the paragraph is currently hidden: set `hidden` to false and change the button label to **Hide paragraph**.
- `else` runs when it is visible: hide it and change the label back.
- `textContent` replaces the text inside the button.
- The two `addEventListener` lines connect each button's click event to its function.
- `<script src="script.js"></script>` loads the file. Placing it at the end of the body means the elements already exist when the script runs.

Save both files and reload the page.
</details>

<details>
<summary>
Show me how to test both JavaScript interactions.
Explain how to identify JavaScript errors in the browser console.
</summary>

---

Test the message button first: click **Show message**. A browser alert should appear with **Hello!**. Click **OK** to dismiss it. There is no message later; the alert is a one-time pop-up.

Test the paragraph toggle: click **Show paragraph**. The paragraph should appear and the button label should change to **Hide paragraph**. Click again: the paragraph disappears and the label returns to **Show paragraph**.

Then check the console:

1. Open the developer tools and click the **Console** tab.
2. Reload the page.
3. Click both buttons while watching the console.

A healthy page shows no red error messages. If you see one, read the filename and line number on its right.

Common problems:

- **Nothing happens on click.** The `id` in the HTML may not match the one in `getElementById`, or the `<script>` tag may be missing or point to the wrong filename.
- **`Uncaught ReferenceError`.** A function or variable name is misspelled, or the script did not load.
- **`Uncaught TypeError: Cannot read properties of null`.** `getElementById` found nothing; check the `id`.
- **`SyntaxError`.** A missing brace, parenthesis or quote. The console points to the line.
- **The toggle works once and then stops.** Check the `if`/`else` logic and the label updates.

Use `console.log(someValue);` in the script to print values while testing. Remove those lines when everything works. When both interactions behave correctly and the console is clear, this step is complete.
</details>

### Section 7: Understanding frontend and backend

<details>
<summary>
Explain frontend and backend development.
Introduce the browser as the place where the frontend runs and the server as the place where backend code runs.
Explain what each part is responsible for.
</summary>

---

Web applications have two halves.

The **frontend** is everything that runs in the user's browser: the HTML that structures the page, the CSS that styles it and the JavaScript that responds to clicks and keys. The frontend is responsible for showing information, collecting input and making the interface understandable.

The **backend** is everything that runs on the server: the application logic and the database that stores information. The backend is responsible for checking requests, applying rules, reading and writing stored information and deciding what response to send.

Think of a restaurant. The dining room — tables, menus, waiters — is the frontend: it is what the customer sees and interacts with. The kitchen is the backend: customers do not go there, but it prepares what they ordered and enforces food-safety rules. The dining room cannot invent a meal; it must send the order to the kitchen.

For a login form:

- The frontend displays the email and password fields and sends the values to the server.
- The backend looks up the account, checks the password and decides whether access is allowed.
- The frontend displays either the dashboard or an error message.

The boundary matters for both design and security. Anything in the browser can be inspected or changed by the user, so the backend must never trust the browser to decide who is allowed in. The frontend may check for obvious mistakes to be helpful, but the backend must check again.

We have not written either half yet. The next step is to draw where each technology will eventually live.
</details>

<details>
<summary>
Create a diagram illustrating the frontend and backend of our planned application.
Show where HTML, CSS and JavaScript run, and where Python and the database will eventually run.
Do not implement the backend yet.
</summary>

---

Here is the plan for our application. It is a diagram, not working code.

```text
+-------------------------------------------+
|              BROWSER (frontend)           |
|                                           |
|  HTML      structure of the page          |
|  CSS       appearance and layout          |
|  JavaScript small browser interactions    |
+-------------------------------------------+
                    |
                    |  HTTP requests and responses
                    |  (typed URLs, form submissions)
                    v
+-------------------------------------------+
|              SERVER (backend)             |
|                                           |
|  Python application logic                 |
|  - receive the request                    |
|  - validate the input                     |
|  - decide what should happen              |
+-------------------------------------------+
                    |
                    |  read and write records
                    v
+-------------------------------------------+
|                DATABASE                   |
|  tables holding users and other records   |
+-------------------------------------------+
```

Reading the diagram from top to bottom: the browser runs HTML, CSS and JavaScript. When the user submits a form, the browser sends a request to the server. The server runs Python, which applies the application's rules, reads or writes the database and builds a response. The response travels back to the browser, which displays it.

Two clarifications:

- The database is not the same thing as the server, although it lives on the server side. The server is the program that decides what to ask the database.
- JavaScript runs in the browser; Python runs on the server. They do not share memory. They communicate through requests and responses.

We will implement only the frontend pieces first. The backend and database parts will come later, after we have learned the tools they need. This diagram will be our map for the whole course.
</details>

<details>
<summary>
Ask me to describe the responsibilities of the frontend and backend using our login example.
Correct any misunderstandings.
</summary>

---

Let us test your understanding with our login example. I will ask; you answer in your own words. Then compare with the model answers.

**1. When the login form appears, which half is responsible?**
Frontend. The browser displays the HTML form and the CSS styles it. The backend has not been contacted yet beyond sending the page.

**2. What happens when the user clicks Log in?**
The frontend collects the email and password and sends them to the backend. The backend looks up the account, checks the password and decides whether to allow access. Then it sends a response that the frontend displays.

**3. Who decides whether the password is correct?**
The backend. The frontend may check that the fields are not empty, but it must not be trusted to verify credentials, because the user controls the browser.

**4. Where is the account information stored?**
In the database, on the server side. The backend reads it and compares the stored password information with what the user submitted.

**5. If the backend is down, what does the user see?**
The frontend may load, but submitting the form cannot succeed. The user should see a clear error rather than a blank page.

**6. Is JavaScript the backend?**
No. JavaScript runs in the browser. Python will run on the server. Both are programming languages, but location and responsibility differ.

Common misconceptions to correct:

- "The browser checks the password, then tells the server." No — the server must check.
- "The database is in the browser." No — it lives on the server side.
- "Frontend and backend are two separate applications." They are two parts of one application, connected by HTTP.

When you can explain all six, you understand the split well enough to continue.
</details>

### Section 8: Introduction to databases

<details>
<summary>
Explain what a database is and why applications need one.
Introduce tables, rows, columns, records and primary keys.
Use a user database as an example.
Do not introduce SQL yet.
</summary>

---

A **database** is an organized place to store information so it can be found and changed later. Programs need one because memory disappears when the program stops, and because several users may need to see the same information.

The main ideas:

- A **table** is one kind of record, like one sheet in a spreadsheet. A users table holds users; a later orders table would hold orders.
- A **column** is one field in that table: name, email, account creation date. Every row has the same columns.
- A **row** is one complete item in the table.
- A **record** is another word for a row: one complete set of related values.
- A **primary key** is a column, or combination of columns, whose value is unique for every row. It gives each record a reliable identity.

Picture a filing cabinet. Each drawer is a table. Inside are index cards; each card is a row. Every card has the same printed fields: name, email, date. The primary key is like a membership number stamped on each card: two members may share a name, but no two members share a number.

For our application, a users table might look like this:

| ID | Name | Email | Created |
|---|---|---|---|
| 1 | Alex | alex@example.com | 2026-01-10 |
| 2 | Sam | sam@example.com | 2026-01-12 |

The ID column is the primary key. If two people are named Alex, the ID still tells them apart. If someone changes their email address, the ID stays the same, so other parts of the application can still refer to the right record.

A database also lets us ask questions: "show every user created this month" or "find the user with email sam@example.com." We will learn the language for those questions later. For now, remember: tables hold rows; columns describe fields; the primary key identifies one row.
</details>

<details>
<summary>
Design a simple users table on paper.
Include an ID, name, email address and account creation date.
Show three example records.
Explain why each column exists.
</summary>

---

Here is a design for the users table. It is a plan on paper, not SQL.

| ID | Name | Email | Created |
|---|---|---|---|
| 1 | Alex Rivera | alex@example.com | 2026-01-10 |
| 2 | Sam Chen | sam@example.com | 2026-01-12 |
| 3 | Taylor Okafor | taylor@example.com | 2026-02-03 |

Each column exists for a reason:

- **ID**: an integer that uniquely identifies the row. It is the **primary key**. We let the database assign 1, 2, 3 and so on; we never reuse a number. Humans do not need to see it, but the application uses it to refer to a specific record.
- **Name**: the person's display name. It is stored as text. Two users may share a name, so it cannot be the primary key.
- **Email**: the address used to contact the user and usually to log in. It is stored as text. In a real design we would require it to be unique, because two accounts with the same email would be confusing.
- **Created**: the date the account was created. Storing it lets us sort users, show recent sign-ups or troubleshoot when an account appeared. We use the international date format `YYYY-MM-DD`, which sorts correctly as text and avoids ambiguity between day and month.

Why not use the email as the primary key? It can change, and changing a primary key is awkward because other records may refer to it. A separate ID stays stable.

Why not store the password in this table yet? We have not covered password handling, and we should never store passwords in readable form. We will add a properly hashed password column in a later section.

The table is deliberately small. We can add columns later when a real need appears.
</details>

<details>
<summary>
Give me a small exercise to check that I understand tables, rows, columns and primary keys.
</summary>

---

Here is a short exercise. Cover the answers below, then write your answers down.

The table:

| ID | Name | Email | Created |
|---|---|---|---|
| 1 | Alex | alex@example.com | 2026-01-10 |
| 2 | Sam | sam@example.com | 2026-01-12 |
| 3 | Taylor | taylor@example.com | 2026-02-03 |

**1. What is the table called, and what does one row represent?**
The table holds users. One row represents one user account.

**2. Name the columns.**
ID, Name, Email, Created.

**3. Which column is the primary key, and why?**
ID, because every row has a different value and that value never changes. Name and email could repeat or change.

**4. Which row contains Taylor's information?**
The row whose ID is 3. ID 3 identifies that record even if the name is changed later.

**5. What does the Email column store, and what type of value is it?**
It stores each user's email address as text.

**6. If two users are both named Alex, how does the database tell them apart?**
By their different ID values. The name alone is not an identity.

**7. What might the Created column be used for?**
Sorting users by sign-up date, finding accounts created in a period or showing recent activity.

**8. Which is a column: "Email" or "sam@example.com"?**
Email is the column; `sam@example.com` is a value stored in one row of that column.

If you can answer these, you understand the vocabulary. A common mistake is to call the whole table a database; a database contains one or more tables. Another is to think a row is a column: a row runs across the fields, a column runs down one field. Correct those two and you are ready to move on.
</details>

### Section 9: Putting the concepts together

<details>
<summary>
Review everything learned so far.
Explain how a browser, HTML, CSS, JavaScript, Python, a server and a database eventually work together.
Use the example of someone registering for an application.
Do not introduce any new technology.
</summary>

---

Let us connect the pieces we have met so far.

The **browser** displays the page and runs HTML, CSS and JavaScript. HTML provides structure, CSS provides appearance and JavaScript handles small interactions in the browser.

The **server** runs Python. When the browser sends a request, Python decides what to do. The **database** stores information so it survives after the program stops.

Here is the registration journey, step by step:

1. The user opens the homepage. The browser requests it, and the server returns HTML, CSS and JavaScript.
2. The user clicks **Register**. The browser shows a form built with HTML. CSS makes it readable.
3. JavaScript may check that the fields are not empty, but that is only a convenience.
4. The user submits the form. The browser sends an HTTP request containing the name and email to the server.
5. Python receives the request. It checks the information properly, because the browser cannot be trusted to do so.
6. Python asks the database whether an account with that email already exists.
7. If the information is valid, Python tells the database to insert a new record.
8. The database confirms the save.
9. Python builds a response — perhaps a dashboard page or a success message.
10. The server sends the response back.
11. The browser displays it.

No new technology is involved. Every piece has a clear job:

- Browser: show, collect, display.
- HTML, CSS, JavaScript: structure, appearance, browser-side behaviour.
- Server and Python: receive, validate, decide.
- Database: remember.

The important habit is to follow one action through all the pieces. When something breaks later, this map tells you where to look: if the page looks wrong, suspect HTML or CSS; if clicking does nothing, suspect JavaScript; if data is missing, suspect the server or database.
</details>

<details>
<summary>
Create a simple written blueprint for our application.
Describe the pages, information and actions it will support.
Keep the initial scope small.
</summary>

---

Here is the written blueprint for the first version.

**Purpose:** let a small team keep a shared list of records, with each person signing in to their own account.

**Screens and actions:**

- **Homepage.** Shows the application name, a one-sentence explanation and links to register or log in. No data changes here.
- **Register.** Collects name, email and password. On success, creates an account and sends the user to the login page with a confirmation message.
- **Login.** Collects email and password. On success, opens the dashboard. On failure, shows a clear error and keeps the email filled in.
- **Dashboard.** Shows a welcome message, the number of records and the five most recently changed records. Links to the records screen.
- **Records.** Lists all records with name and a short description. Buttons allow adding, editing and deleting one record. Deleting asks for confirmation.

**Information stored:** users (ID, name, email, password information, created date) and records (ID, owner, name, description, created and updated dates).

**Rules:** only a logged-in user can see the dashboard and records; a user can change only their own records; an email address can belong to only one account.

**Deliberately out of scope for version one:** password reset, email confirmation, search, pagination, file uploads, multiple user roles, reporting and an API for other programs.

The scope is small on purpose. Each screen has one job, and each rule is testable. We are not writing code yet; the blueprint is a promise about what the first version will and will not do. Later sections will add features one at a time, and the blueprint should be updated when that happens.
</details>

<details>
<summary>
Review the blueprint and create a list of requirements that can be tested later.
Explain how we will know when each feature is complete.
</summary>

---

Turn the blueprint into requirements that can be tested. A **requirement** is a statement about what the application must do. A **testable** requirement says how we will know it is true.

Here is the first list:

1. **Homepage loads.**
   - Test: open the homepage.
   - Complete when: the page shows the application name, an explanation and links to register and log in.

2. **A new user can register.**
   - Test: submit the registration form with a name, a new email and a password.
   - Complete when: the account is stored and a confirmation is shown.

3. **Registration rejects missing or invalid information.**
   - Test: submit with an empty name, an invalid email and a password that is too short.
   - Complete when: each case shows a clear message and no account is stored.

4. **A registered user can log in.**
   - Test: submit the correct email and password.
   - Complete when: the dashboard opens and shows the user's name.

5. **Login rejects wrong details.**
   - Test: submit a wrong password and an unknown email.
   - Complete when: access is denied and no private information is shown.

6. **The dashboard shows a summary.**
   - Test: log in as a user with known data.
   - Complete when: the record count and recent records match the stored data.

7. **A user can add, view, edit and delete a record.**
   - Test: perform each action and check the result on screen and in the stored data.
   - Complete when: all four actions succeed and the list updates.

8. **Private pages require login.**
   - Test: open the dashboard and records pages without logging in.
   - Complete when: the application redirects to login or refuses access.

A feature is complete only when its test passes from a clean starting state, not because the code looks finished. Keep this list with the project; later sections will add requirements, and completing them should not break earlier ones. When every item passes, version one is done.
</details>

## Phase 2: Preparing the development environment

**Objective:** Install and understand the tools required to build the application.

### Section 10: Understanding the terminal

<details>
<summary>
Explain what a terminal is.
Introduce commands, directories, file paths and the current working directory.
Explain why developers use terminals.
</summary>

---

A **terminal** is a text-based way of giving instructions to a computer. Instead of clicking icons, you type a command, press Enter and read the result. The terminal is also called a command line, shell or console; these names are close enough for now.

Important ideas:

- A **command** is an instruction with a name, sometimes followed by options and a target. `ls` lists files; `cd notes` changes directory.
- A **directory** is a folder. Directories can contain files and other directories.
- A **file path** is the route to a file or folder. An **absolute path** starts from the root of the filesystem, such as `/Users/harper/projects`. A **relative path** starts from where you are now, such as `notes` or `../data`.
- The **current working directory** is the folder the terminal is currently "inside." Commands that use relative paths resolve against it.

On macOS or Linux, `pwd` prints the current working directory. `ls` lists its contents. On Windows PowerShell, `Get-Location` and `dir` are the equivalents, though `pwd` and `ls` often work too.

Why do developers use terminals?

- **Precision.** A command says exactly what will happen.
- **Repeatability.** The same command works every time and can be saved for later.
- **Speed.** Moving between folders and running programs takes one line.
- **Remote work.** Servers usually have no graphical desktop; the terminal is the only way in.
- **Evidence.** Output and error messages are shown directly.

Think of the terminal as a conversation with the computer: you type a request, the computer answers in text. Mistakes are normal; most commands are safe to repeat, and you can always print your location with `pwd`.
</details>

<details>
<summary>
Guide me through creating a project folder using the terminal.
Show how to enter the folder, list its contents and create another folder inside it.
Provide operating-system-specific instructions.
</summary>

---

Open a terminal. On macOS, use Terminal from Applications or Spotlight. On Windows, use PowerShell. On Linux, use your distribution's terminal.

**macOS or Linux:**

```bash
mkdir my-application
cd my-application
mkdir notes
ls
```

**Windows PowerShell:**

```powershell
New-Item -ItemType Directory my-application
Set-Location my-application
New-Item -ItemType Directory notes
Get-ChildItem
```

What each command does:

- `mkdir my-application` creates a folder named `my-application` in the current directory. `mkdir` means "make directory."
- `cd my-application` changes into it. This is now the current working directory.
- `mkdir notes` creates a second folder inside the first.
- `ls` (or `Get-ChildItem`) lists what is there. You should see `notes`.

On Windows, `New-Item -ItemType Directory` is the long form of `mkdir`; `mkdir` itself usually works. `Set-Location` is the long form of `cd`.

If the terminal says a file or directory already exists, you may have run the command twice; that is harmless. If it says permission denied, you are probably in a folder you do not own; move to your home or projects folder first.

Use `pwd` (macOS/Linux) or `Get-Location` (Windows) to confirm where you are. Paths can be long; pressing Tab completes names automatically and reduces typing errors.
</details>

<details>
<summary>
Show me how to verify that the project folder and notes folder exist.
Explain what to do if a command is not recognized.
</summary>

---

Run the listing command again:

- macOS or Linux: `ls`
- Windows PowerShell: `Get-ChildItem`

You should see `notes` in the output. To be certain, use `cd notes` and then `pwd` (or `Get-Location`). The path should end with `my-application/notes`. Then `cd ..` returns to the parent folder.

You can also verify with the graphical file manager: open Finder or File Explorer, navigate to your home folder and look for `my-application`, then `notes` inside it. The terminal and the file manager show the same files.

If a command is not recognized:

- **Check the spelling.** Commands are case-sensitive on macOS and Linux. `LS` is not `ls`.
- **Check the operating system.** `ls` and `dir` are not identical everywhere, though many modern shells accept both.
- **Check the shell.** You may be in a different terminal program than expected. The prompt usually shows your shell's name.
- **Check for invisible characters.** Copying commands can bring in curly quotes. Retype simple commands.
- **Read the error.** "command not found" means the shell does not know that name. It does not mean the computer is broken.

When `ls` shows the `notes` folder and `pwd` shows the expected path, this step is verified.
</details>

### Section 11: Installing Python

<details>
<summary>
Explain how Python is installed and how the computer executes Python programs.
Explain the difference between Python source code and the Python interpreter.
</summary>

---

Installing Python means putting the **Python interpreter** on your computer. The interpreter is the program that reads Python instructions and carries them out.

Two things are easy to confuse:

- **Python source code** is the text you write in a `.py` file. It is instructions for humans and for the interpreter. By itself it does nothing.
- The **Python interpreter** is the executable program, often named `python` or `python3`, that reads source code and executes it.

Think of a recipe and a cook. The recipe is the source code: written steps. The cook is the interpreter: the thing that reads the steps and actually produces the dish. You can own a recipe without a cook, and you can have a cook with no recipe; you need both to get dinner.

When you run:

```bash
python hello.py
```

the shell starts the interpreter and hands it the file. The interpreter reads the file from top to bottom, performs each instruction and prints any output. It does not compile a permanent program in the way some other languages do; it translates and runs the code as needed.

Installation also matters for the **version**. Python changes over time, and a program written for one version may not run on an older one. We will check the version explicitly. A second interpreter may already be on your computer, especially on macOS or Linux, so we will be clear about which one we are using.

The source file is yours to edit. The interpreter is a tool you install once and reuse for every program.
</details>

<details>
<summary>
Guide me through installing Python on my operating system.
Show me how to create a file called hello.py containing a simple message.
</summary>

---

Install Python from the official source, https://www.python.org/downloads/. Use a current Python 3 release.

**Windows:** download the installer, run it, and tick **Add python.exe to PATH** on the first screen. That option lets the terminal find Python by name. Then open PowerShell and check:

```powershell
python --version
```

**macOS:** the installer package is the simplest route, or use Homebrew with `brew install python`. Check with:

```bash
python3 --version
```

**Linux:** use your distribution's package manager, for example `sudo apt install python3`, then check `python3 --version`.

You should see a version number such as `Python 3.12.4`.

Now create `hello.py` in your project folder:

```python
print("Hello, world!")
```

Explaining the single line:

- `print` is a built-in function that displays a value.
- The parentheses contain what to display.
- `"Hello, world!"` is a string: text surrounded by quotes. The quotes mark where the text starts and ends; they are not printed.

This is the traditional first program because it proves the toolchain works: you can create a file, the interpreter can read it and output can reach the terminal. We will make it more useful shortly.
</details>

<details>
<summary>
Show me how to run the Python program from the terminal.
Explain how to verify the Python version.
</summary>

---

Open a terminal in the folder containing `hello.py` and run:

```bash
python3 hello.py
```

On Windows, or on systems where `python` points to Python 3, this may be:

```bash
python hello.py
```

The terminal should print:

```text
Hello, world!
```

To verify the interpreter version, run:

```bash
python3 --version
```

or on Windows:

```powershell
python --version
```

You should see a line such as `Python 3.12.4`. Record which command worked on your system; you will use it consistently.

If nothing happens or you get an error:

- **`python: command not found` or `'python' is not recognized`.** Python is not on the PATH, or the command is named differently. Try `python3`.
- **`can't open file 'hello.py'`.** The terminal is in the wrong folder. Use `pwd` or `Get-Location`, then `cd` to the correct folder.
- **A `SyntaxError`.** Check the quotes and parentheses in the `print` line.
- **The output appears and then the prompt returns.** That is normal; the program has finished.

When the output is exactly `Hello, world!` and the version command reports Python 3, this step is verified.
</details>

### Section 12: Installing a code editor

<details>
<summary>
Explain what a code editor is and why developers use one.
Introduce Visual Studio Code as our chosen editor.
Explain the difference between editing code and executing code.
</summary>

---

A **code editor** is a program for writing and organizing source code. Any text editor can open a `.py` file, but a code editor is built for the job.

It provides:

- **Syntax highlighting**, which colours keywords, strings and comments so structure is easier to see.
- **Line numbers**, which help you find the line named in an error message.
- **Automatic indentation**, which matters in Python.
- **File browsing**, so you can open a whole project folder rather than one file at a time.
- **Search and replace** across files.
- **Integrated terminal**, so you can run commands without switching windows.
- **Extensions**, which add support for specific languages and tools.

We will use **Visual Studio Code**, usually called VS Code. It is free, runs on macOS, Windows and Linux and is widely used, so help is easy to find.

One distinction matters: **editing code is not executing code**. The editor is where you write and save a file. Python is the program that runs it. In VS Code you can do both, because it can open a terminal, but they are separate actions. If a change does not appear when you run the program, the first thing to check is whether you saved the file.

Think of the editor as a notebook and Python as the kitchen. Writing a recipe in the notebook does not cook it. You still have to hand it to the kitchen.
</details>

<details>
<summary>
Guide me through installing Visual Studio Code.
Open our project folder, create a Python file and enter a simple program.
</summary>

---

Download VS Code from https://code.visualstudio.com/ and install it for your operating system.

Then:

1. Open VS Code.
2. Choose **File → Open Folder** (macOS: **File → Open...** and select the folder).
3. Select your `my-application` folder. If a trust prompt appears, accept it for your own project.
4. In the Explorer panel on the left, click the new-file icon and name the file `hello.py`.
5. Enter:

```python
print("Hello from VS Code")
```

Explaining the code:

- `print` displays a value.
- The parentheses hold the value to display.
- `"Hello from VS Code"` is a string: text in double quotes.

Save the file with Ctrl+S (Cmd+S on macOS). The tab should stop showing a dot or unsaved marker.

Why open the folder rather than just the file? VS Code then treats the folder as the project: the Explorer shows every file, search covers the whole project, integrated terminals start in the right place and relative paths work predictably. Opening a single file can leave you editing a copy while running another.

If the Explorer is not visible, choose **View → Explorer**. If the file is not where you expected, check the title bar and the folder name at the top of the Explorer.
</details>

<details>
<summary>
Show me how to save the file and run it from the terminal.
Explain how to confirm that the correct project folder is open.
</summary>

---

Save the file first: Ctrl+S on Windows/Linux, Cmd+S on macOS. An unsaved file has a dot or filled circle on its tab; a saved file does not.

Open the integrated terminal with **Terminal → New Terminal** (or Ctrl+` / Cmd+`). It should start in the folder you opened. Check:

- macOS/Linux: `pwd`
- Windows PowerShell: `Get-Location`

The path should end with `my-application`. Then run:

```bash
python hello.py
```

or `python3 hello.py` if that is the command that worked earlier. The terminal should display:

```text
Hello from VS Code
```

To confirm that the correct project folder is open:

- The Explorer panel title shows `MY-APPLICATION`.
- The integrated terminal's current directory matches that folder.
- The tab for `hello.py` is inside the project.
- Running `ls` or `Get-ChildItem` shows `hello.py` and any other project files.

A common problem is editing a file in one folder while the terminal is in another. The run then uses an old file or fails to find the file. When in doubt, `pwd` first, then run.

When the message appears and the folder checks agree, the editor and terminal are working together.
</details>

### Section 13: Understanding Python packages

<details>
<summary>
Explain what a Python package is.
Introduce reusable libraries and explain why programmers install packages instead of writing every feature themselves.
Introduce pip as Python's package installer.
</summary>

---

A **Python package** is a bundle of reusable code that someone else has written and shared. Instead of solving every problem from scratch, we install a package and call its functions.

A package usually contains one or more **modules**: files of Python code with functions, classes and constants. A **library** is a broader word for a collection of reusable code; people often use "package" and "library" interchangeably in everyday speech.

Why use packages?

- **Time.** Someone has already solved the problem and tested it.
- **Quality.** Popular packages have many users and bug reports, which usually improves them.
- **Focus.** We spend our effort on our application, not on rebuilding common tools.
- **Consistency.** Standard tools are easier for others to understand.

**pip** is Python's package installer. It downloads packages from the Python Package Index (PyPI), a public catalogue, and puts them into the Python environment you are using.

Typical commands:

```bash
python -m pip install requests
python -m pip show requests
```

The first installs; the second reports what is installed.

Two cautions:

- Install only packages you need. Every dependency adds something that can change or break.
- A package runs code on your computer. Prefer well-known packages and check the spelling of the name; a misspelled name may install something unrelated.

We will install one small, harmless package next to see the process.
</details>

<details>
<summary>
Demonstrate installing a small, harmless Python package in our project environment.
Show how to check that it is installed.
</summary>

---

Open a terminal in your project folder and run:

```bash
python -m pip install requests
```

On some systems, use `python3 -m pip install requests`.

What the parts mean:

- `python` starts Python.
- `-m pip` tells Python to run the `pip` module. This is more reliable than typing `pip` directly, because it uses the same Python you will run your programs with.
- `install` is the pip command.
- `requests` is the package name. `requests` is a small library for fetching data from web addresses; installing it is harmless even if we do not use it yet.

You should see messages about collecting the package and installing dependencies, ending with a line such as `Successfully installed requests-2.32.3`.

Check it:

```bash
python -m pip show requests
```

The output includes the name, version, location and dependencies. The location tells you which Python environment received the package; it should match the interpreter you are using.

If the terminal cannot reach the network, check your internet connection and any company proxy settings. If pip is not found, use `python -m ensurepip` or reinstall Python with pip included. If permission is denied, do not use `sudo`; create and activate a virtual environment, which we cover in the next section.
</details>

<details>
<summary>
Show me how to inspect the installed package and import it from Python.
Explain how to diagnose an installation failure.
</summary>

---

First inspect the installed package:

```bash
python -m pip show requests
```

The output includes:

- **Name**: `requests`.
- **Version**: the installed version number.
- **Location**: the folder containing the package. Confirm it is inside the Python environment you expect.
- **Requires**: other packages it depends on.

Then import it from Python. A one-line program proves the import works:

```bash
python -c "import requests; print(requests.__version__)"
```

`-c` tells Python to run the quoted code without a file. `import requests` loads the package; `requests.__version__` reads its version attribute. If a version number prints, the package is available.

You can also start an interactive session with `python`, type `import requests`, and press Enter. No output means success. Type `exit()` to leave.

If installation failed, read the last line of the error first:

- **`No module named pip`**: pip is missing; run `python -m ensurepip`.
- **`Could not find a version`**: the package name is misspelled, or the network cannot reach PyPI.
- **`Permission denied`**: you are installing into a system folder. Use a virtual environment instead of `sudo`.
- **SSL or proxy errors**: the network is intercepting traffic; ask your IT support about proxy settings.
- **Package found but import fails**: the install may have gone into a different Python. Compare the Location from `pip show` with the interpreter from `which python` or `where python`.

When `import requests` runs without error, the installation is verified.
</details>

### Section 14: Understanding virtual environments

<details>
<summary>
Explain what a Python virtual environment is.
Explain why different projects may need different package versions.
Use a simple analogy.
</summary>

---

A **Python virtual environment** is a private folder that holds its own copy of the Python interpreter and its own set of installed packages. Activating it makes the terminal use that copy instead of the system-wide Python.

Why we need one: different projects may need different packages, or different versions of the same package. One project might need version 1 of a library while another needs version 2. If both are installed into one shared Python, they collide. A virtual environment keeps each project's tools separate.

A simple analogy: a virtual environment is a **separate toolbox for each project**. The household toolbox — the system Python — stays clean. Your woodworking project has its own hammer and screws; your electronics project has its own soldering iron. Installing a tool in one box does not put it in the other.

The environment lives in a folder, conventionally named `.venv`, inside the project. That folder contains a Python executable, a `pip` and a `site-packages` folder for installed packages. The leading dot makes it hidden on macOS and Linux and signals that it is not source code.

Two consequences:

- Packages must be installed after the environment is activated, so they land in `.venv`.
- If the environment is deleted, the project's packages are gone, but the source code is untouched. Recreating it is a normal repair step.

We will create one for our application next. We will not commit `.venv` to version control; it is generated, not source.
</details>

<details>
<summary>
Create a virtual environment for our application.
Show how to activate and deactivate it on my operating system.
Explain how package installation works inside it.
</summary>

---

From your project folder, create the environment:

```bash
python -m venv .venv
```

This runs the `venv` module, which creates a folder named `.venv` containing a private Python and pip.

Activate it.

**macOS or Linux:**

```bash
source .venv/bin/activate
```

**Windows PowerShell:**

```powershell
.\.venv\Scripts\Activate.ps1
```

**Windows Command Prompt:**

```bat
.venv\Scripts\activate.bat
```

When activation succeeds, the prompt gains a prefix such as `(.venv)`. That prefix is your evidence that the environment is active.

Inside an active environment, install packages normally:

```bash
python -m pip install requests
```

Because `python` now points into `.venv`, the package is installed into that project's environment, not the system-wide one. The same command in another project with a different environment installs there instead.

To leave the environment:

```bash
deactivate
```

The prompt prefix disappears, and `python` returns to the system interpreter. The `.venv` folder and its packages remain; you can activate again whenever you work on the project.

If PowerShell refuses to run the activation script because of execution policy, run:

```powershell
Set-ExecutionPolicy -Scope CurrentUser RemoteSigned
```

Then try activating again. If activation seems to work but the prompt does not change, the script may have failed quietly; check with the verification steps next.
</details>

<details>
<summary>
Show me how to confirm that the virtual environment is active and that Python packages are being installed into it.
</summary>

---

Confirm activation in three ways.

**1. The prompt.** You should see `(.venv)` at the start of the prompt. It is a convenience, not proof; the next checks are stronger.

**2. Which Python is being used.**

- macOS/Linux: `which python`
- Windows PowerShell: `Get-Command python`

The path should include your project's `.venv`, for example `/Users/harper/my-application/.venv/bin/python` or `C:\Users\harper\my-application\.venv\Scripts\python.exe`. If it points to `/usr/bin/python` or a system location, the environment is not active.

**3. Which pip is being used.**

```bash
python -m pip --version
```

The output ends with the path to pip and the Python version. It should include `.venv` in the location.

Then install a small package and check where it landed:

```bash
python -m pip install requests
python -m pip show requests
```

The `Location` line should be inside `.venv/lib/.../site-packages` or `.venv\Lib\site-packages`.

If the checks disagree:

- Re-run the activation command for your operating system.
- Close and reopen the terminal if the prompt did not change.
- On Windows, check the execution policy message described in the previous step.
- Make sure you created the environment in the project folder you are actually in.

When `which python` points into `.venv` and `pip show` reports a location inside `.venv`, packages are being installed into the project's environment. This step is verified.
</details>

### Section 15: Organizing project files

<details>
<summary>
Explain why applications use folders and separate files.
Introduce Python files, HTML files, CSS files, JavaScript files and configuration files.
Explain what each is for.
</summary>

---

A project that keeps everything in one file quickly becomes impossible to navigate. Folders and separate files give each part of the work a clear home, so you can find it, change it and test it without disturbing everything else.

Think of a kitchen. Recipes live in one drawer, pots in another, and the shopping list on the fridge. You could pile everything on one counter, but then finding the salt takes longer and one spill ruins the whole pile. Files work the same way.

The file types we will use have different jobs:

- **Python files** (`.py`) contain instructions that Python executes. This is where the application's logic lives: reading input, checking rules, updating records.
- **HTML files** (`.html`) describe the structure and content of a webpage: headings, paragraphs, forms and buttons.
- **CSS files** (`.css`) describe appearance: colours, spacing, fonts and layout.
- **JavaScript files** (`.js`) contain instructions that run in the browser, such as responding to a click without reloading the page.
- **Configuration files** hold settings rather than behaviour: which mode the application runs in, where its data lives, and which files Git should ignore. They are read by a program rather than executed as application logic.

Separating these matters because each tool understands its own file type, a change to appearance does not risk breaking logic, and a reader can tell at a glance what a file is for. Our application is mostly Python for now; the HTML, CSS and JavaScript files will arrive when we build the screen. We will add each file only when we need it, so the project stays understandable.
</details>

<details>
<summary>
Create a simple project folder structure.
Include only the files and folders that we currently need.
Explain the purpose of each one.
</summary>

---

We will keep the structure small and add folders only when a real file needs them. Start in the `my-application` folder, then organize the existing files.

**macOS or Linux:**

```bash
cd my-application
mkdir practice
mv hello.py practice/
```

**Windows PowerShell:**

```powershell
Set-Location my-application
New-Item -ItemType Directory practice
Move-Item hello.py practice\
```

The structure is now:

```text
my-application/
├── .venv/            private Python environment (generated; do not edit)
├── notes/            your own notes, not application code
├── practice/         small exercise programs
│   └── hello.py      the first program, moved here
├── README.md         what the project is and how to run it
└── .gitignore        files Git should not track
```

Each part has one purpose:

- **`my-application/`** is the root. Open this folder in VS Code so every relative path starts here.
- **`.venv/`** holds the project's private Python and packages. It is generated, not source; never edit it and never commit it.
- **`notes/`** keeps plain-language notes and reminders. It is not imported by any program.
- **`practice/`** keeps the small programs from the Python lessons together, away from application files.
- **`README.md`** is the front door. A newcomer should learn what the project is and how to run it.
- **`.gitignore`** tells Git which generated or private files to skip.

Create `README.md` with this content:

```markdown
# My Application

A learning project for building a web application.

## Running `hello.py`

Activate `.venv`, then run:

    python practice/hello.py
```

Create `.gitignore` with:

```text
.venv/
__pycache__/
```

`__pycache__/` is a folder Python creates when it imports files; it is generated, so Git should ignore it. We are not creating an HTML, CSS or JavaScript folder yet because we have no such files. Sections later will add them when they are needed, and the structure will grow with them.
</details>

<details>
<summary>
Check the project structure and verify that each file is in the correct location.
Explain how to open and edit each file in Visual Studio Code.
</summary>

---

First check the structure from the terminal. From inside `my-application`:

**macOS or Linux:**

```bash
pwd
ls -a
```

**Windows PowerShell:**

```powershell
Get-Location
Get-ChildItem -Force
```

The current directory should end in `my-application`. The listing should show `.venv`, `notes`, `practice`, `README.md` and `.gitignore`. The `-a` and `-Force` options reveal names beginning with a dot, which ordinary listings hide. Then confirm the moved program still runs:

```bash
python practice/hello.py
```

You should see `Hello, world!`, proving `hello.py` is in the new location and the virtual environment is still usable.

Now open the folder in VS Code with **File → Open Folder** and choose `my-application`. The Explorer should show the same five entries. If it does not show dot-files, that is normal for some file browsers; VS Code does show `.gitignore` and `.venv`.

Open and edit each file:

- **`README.md`**: click it, edit the text, save with Ctrl+S (Cmd+S on macOS). Press Ctrl+Shift+V (Cmd+Shift+V) to preview the formatted Markdown.
- **`.gitignore`**: click it and confirm the two lines shown earlier. Each line is a pattern, not a command.
- **`practice/hello.py`**: expand `practice`, click `hello.py`, change the message, save, then rerun the command above.
- **`notes/`**: right-click the folder and choose **New File** to add a note such as `ideas.md`.
- **`.venv/`**: do not edit anything inside. It belongs to Python, not to us.

Common problems: if `practice/hello.py` is missing, the move command ran in the wrong folder; check `pwd`. If VS Code shows only one tab and no Explorer, you opened a file rather than a folder; reopen the folder. If the run says `can't open file`, the terminal is not in `my-application`; `cd` there first. When the listing, the Explorer and the program output agree, the structure is verified.
</details>

### Section 16: Understanding application configuration

<details>
<summary>
Explain application configuration and environment variables.
Introduce the idea that settings such as application mode, database location and secret keys should be configurable without changing source code.
Explain why secrets must be protected.
</summary>

---

**Configuration** means the settings a program reads when it starts, as opposed to the rules it follows while running. The same application can run on your laptop, a colleague's laptop and a server, with different settings but identical source code.

An **environment variable** is a named value that the operating system passes to a program. The program asks for a name such as `APP_MODE` and receives the value the environment supplies. Think of a thermostat: the heating system is the same machine, but the dial changes the behaviour for a particular room. The recipe does not change; the setting does.

Three settings matter for us:

- **Application mode** such as `development` or `production`. Development can show detailed error messages; production must not reveal internals to strangers.
- **Where the application keeps its data.** The location may differ between your machine and a server. (Later we will use a database file; for now, think of a folder.)
- **Secret keys.** A secret key is a private value used to protect accounts or sign information. It is like the master key to a building: anyone who has it can act as the building's owner.

These belong in configuration because they change by environment and should not require editing code. More importantly, a secret written into source code is copied into every clone of the project, every backup, every screenshot and every chat message. Anyone who ever sees the repository has it. Removing it later does not remove it from history, and you cannot easily tell who copied it.

The safe habit is: code contains the logic and harmless defaults; configuration supplies environment-specific values; secrets live only in a private place, are never printed or committed, and are replaced (rotated) if exposed. We will use environment variables and a local `.env` file, with no extra framework.
</details>

<details>
<summary>
Create an example .env.example file and a simple configuration approach.
Explain which values belong in configuration and which belong in application code.
Do not introduce a configuration framework unnecessarily.
</summary>

---

We need three files, all in the project root: `.env.example`, `.env` and `config.py`.

Create `.env.example` first. This is the safe template that can be shared:

```text
# Copy this file to .env and replace the sample values.

APP_NAME=My Application
APP_MODE=development
DATA_DIR=data
SECRET_KEY=replace-with-a-long-random-value
```

Each line is a name, an equals sign and a value. Blank lines and lines starting with `#` are comments. Now copy the file to `.env` and put your real value in `SECRET_KEY`. Do not put a real secret in `.env.example`; that file is documentation.

Create `config.py`:

```python
import os

APP_NAME = os.getenv("APP_NAME", "My Application")
APP_MODE = os.getenv("APP_MODE", "development")
DATA_DIR = os.getenv("DATA_DIR", "data")
SECRET_KEY = os.getenv("SECRET_KEY", "")
```

`import os` loads a module that comes with Python; no installation is needed. `os.getenv("APP_MODE", "development")` means: look for an environment variable named `APP_MODE`; if it is not set, use `"development"`. The second value is a safe fallback, not a secret. Leaving the `SECRET_KEY` fallback empty makes a missing secret obvious instead of silently using a value that looks real.

Which values belong in configuration? Anything that differs between machines or environments, or that must stay private: the application name, the mode, the data folder and the secret key. Which belong in code? Behaviour, fixed labels, rules and harmless defaults.

Python does **not** read `.env` automatically, and we are not adding a configuration framework. For now, the `.env` file is your private record of the values, and you supply the same names in the terminal before running a program. On macOS or Linux use `export APP_MODE=development`; in PowerShell use `$env:APP_MODE = "development"`. A hosting service later will supply environment variables the same way.
</details>

<details>
<summary>
Demonstrate changing a harmless application setting and verifying that the application reads the new value.
Explain how to ensure real secret files are excluded from version control.
</summary>

---

We will change `APP_MODE`, a harmless setting, and prove that a program reads the new value.

Create `config_check.py` in the project root:

```python
from config import APP_NAME, APP_MODE

print("Application name:", APP_NAME)
print("Application mode:", APP_MODE)
```

The first line means: open `config.py` and bring the values named `APP_NAME` and `APP_MODE` into this file. We will study modules properly later; for now, it simply reuses the configuration we already wrote.

Run it from the project root:

```bash
python config_check.py
```

You should see:

```text
Application name: My Application
Application mode: development
```

Now set the mode for one command only.

**macOS or Linux:**

```bash
APP_MODE=testing python config_check.py
```

**Windows PowerShell:**

```powershell
$env:APP_MODE = "testing"
python config_check.py
Remove-Item Env:APP_MODE
```

The same program should now print `Application mode: testing`. The new value came from the environment, not from editing the source. If you want it to persist in the current terminal, use `export APP_MODE=testing` on macOS or Linux; `unset APP_MODE` removes it.

Now protect the real secret file. Open `.gitignore` and add `.env`:

```text
.venv/
.env
__pycache__/
```

Verify:

```bash
git status --short
git check-ignore -v .env
```

`git status` should not list `.env`. `git check-ignore` should print the matching `.gitignore` line. If `.env` was already tracked before you added the rule, run `git rm --cached .env`; this stops tracking it but keeps your local copy. Because the old value remains in history, replace the secret with a new one. Never put real values in `.env.example` or `config.py`.

If something goes wrong:

- **`ModuleNotFoundError: No module named 'config'`**: run the command from `my-application`, and check that the file is named exactly `config.py`, not `config.py.txt`.
- **The mode still says `development`**: check the spelling of `APP_MODE`, confirm you are in the same terminal where you set it, and print it with `echo $APP_MODE` (macOS/Linux) or `$env:APP_MODE` (PowerShell).
- **`.env` still appears in `git status`**: the ignore rule is missing, misspelled or in a different file. `git check-ignore -v .env` explains which rule matched, if any. If `.env` was already tracked, untrack it as described above.
- **`git check-ignore` prints nothing**: no rule matches. Run it from the repository root and inspect `.gitignore` for the exact name `.env`.
- **`fatal: not a git repository`**: this folder has not been initialized for Git yet. Run `git init` from `my-application`, then repeat the check.

Success looks like this: the program prints `development` normally and `testing` when the variable is set, and `.env` is absent from `git status`. At that point the configuration is working and the secret file is protected.
</details>

### Section 17: Verify the development environment

<details>
<summary>
Explain how all our development tools fit together.
Review Python, the virtual environment, Visual Studio Code and the terminal.
</summary>

---

These four tools each do one job. Keeping the jobs separate is what makes the setup understandable.

- **Visual Studio Code** is the editor. It opens the project folder, shows the files, lets you type code and saves the result to disk. It does not execute Python.
- **The terminal** is where you give commands. It has a current working directory, so the command `python check_environment.py` only works when the terminal is in the folder containing that file.
- **Python** is the interpreter. It reads a `.py` file from top to bottom and performs the instructions.
- **The virtual environment** is a private toolbox inside the project. Activating it changes which Python and which installed packages the terminal uses. It does not edit code and it does not run anything by itself.

The flow is a loop:

```text
VS Code: write and save a file
            |
            v
Terminal: activate .venv, run "python file.py"
            |
            v
Python interpreter: reads the saved file, produces output
            |
            v
Terminal: shows the output; return to VS Code
```

Think of a workshop. VS Code is the notebook where you write instructions, the terminal is the workbench where you issue them, Python is the machine that performs them, and `.venv` is the labeled toolbox that belongs to this project. Using another project's toolbox would give you the wrong tools.

The evidence that they are connected is simple: `which python` (macOS/Linux) or `Get-Command python` (Windows) points into `.venv`, and running a saved file produces the expected output in the terminal. If any one piece is wrong — unsaved file, wrong folder, inactive environment — the chain breaks at that point, which is why we check each link.
</details>

<details>
<summary>
Create a simple Python program in our project.
Save it and document how to run it.
</summary>

---

Create a file named `check_environment.py` in the project root, beside `config.py`:

```python
# Run from the my-application folder with:
# python check_environment.py

import os
import platform

print("Environment check")
print("Python version:", platform.python_version())
print("Current folder:", os.getcwd())
```

What each part does:

- Lines beginning with `#` are comments. Python ignores them; they are notes for the reader.
- `import os` loads the operating-system module. We also used it in `config.py`.
- `import platform` loads a module that reports details about the machine and the Python installation. It comes with Python.
- `platform.python_version()` returns just the version number, such as `"3.12.4"`, as a short string that fits on one line.
- `os.getcwd()` returns the current working directory as a string, so the program reports where it is actually running rather than a label typed into the source.
- `print("Python version:", platform.python_version())` passes two values to `print`, separated by a comma. `print` displays them with a space between them. The string is a label; the second value is the version.

Save the file with Ctrl+S (Cmd+S on macOS). An unsaved tab shows a dot or filled circle; a saved tab does not.

Now document the command in `README.md`. Add a section like this:

```markdown
## Running the environment check

Activate the virtual environment, then run:

    python check_environment.py
```

The indented line is how Markdown shows a command without treating it as part of the paragraph.

Run it from the project root:

```bash
python check_environment.py
```

If `python` is not found, use `python3`. You should see three lines beginning with `Environment check`, `Python version:` and `Current folder:`. The version details and folder path will differ from machine to machine; the folder should end in `my-application`. The labels prove that the saved file is the one being executed and that Python is running inside the project.
</details>

<details>
<summary>
Perform a complete environment check.
Verify that Python runs, the virtual environment activates and the editor opens the project.
Produce a checklist of successful results.
</summary>

---

Work through the checks in order. Each one tests a different link in the chain.

1. **Open the project folder in VS Code.** The Explorer should show the project files, including `.venv`, `notes`, `practice`, `README.md`, `.gitignore`, `config.py`, `.env.example`, `.env` and `check_environment.py`. The Explorer title should say `MY-APPLICATION`.
2. **Open a terminal inside VS Code** with **Terminal → New Terminal**. Run `pwd` (macOS/Linux) or `Get-Location` (Windows PowerShell). The path should end in `my-application`.
3. **Activate the environment.** On macOS/Linux run `source .venv/bin/activate`; on Windows PowerShell run `.\.venv\Scripts\Activate.ps1`. The prompt should gain the prefix `(.venv)`.
4. **Check which Python is used.** Run `which python` or `Get-Command python`. The path should include `.venv`.
5. **Check the version.** Run `python --version`. You should see `Python 3` followed by a version number.
6. **Run the check program.** Run `python check_environment.py`. You should see the labels `Environment check`, `Python version:` and `Current folder:`; the folder path should end in `my-application`.
7. **Check pip.** Run `python -m pip --version`. The reported location should include `.venv`.
8. **Run an older program.** Run `python practice/hello.py`. You should see `Hello, world!`.

Checklist of successful results:

- [ ] VS Code shows the whole project, not a single file.
- [ ] The terminal's current directory is `my-application`.
- [ ] The prompt shows `(.venv)`.
- [ ] `which python` / `Get-Command python` points into `.venv`.
- [ ] Python reports version 3.
- [ ] `check_environment.py` prints all three expected lines.
- [ ] `pip` reports a location inside `.venv`.
- [ ] `practice/hello.py` still runs.

Typical failures: `python: command not found` means Python is not on the PATH; try `python3`. `can't open file 'check_environment.py'` means the terminal is in the wrong folder; use `pwd` and `cd`. If the prompt has no `(.venv)`, activation failed; rerun the command for your operating system, and on Windows check the execution policy. If `which python` points outside `.venv`, the environment is not active. When every box is ticked, the development environment is verified and Section 17 is complete.
</details>

## Phase 3: Learning Python through practical examples

**Objective:** Become comfortable with the Python concepts needed to understand our application.

### Section 18: Python data types

<details>
<summary>
Explain Python data types.
Introduce strings, integers, floating-point numbers and Boolean values.
Explain why different kinds of information have different types.
</summary>

---

A **data type** is a category that tells Python what a value is and which operations make sense for it. Python decides the type from the way you write the value; you do not declare it separately.

The four types we need now are:

| Type | Plain meaning | Examples |
|---|---|---|
| **String** (`str`) | Text | `"Harper"`, `"harper@example.com"`, `"28"` |
| **Integer** (`int`) | A whole number | `28`, `0`, `-5` |
| **Float** | A number with a decimal point | `98.6`, `0.5`, `3.0` |
| **Boolean** (`bool`) | True or false | `True`, `False` |

Quotes are how you write a string; they mark where the text begins and ends, and they are not part of the value. `"28"` is text, while `28` is a number. A decimal point makes a float. Booleans are written with a capital first letter and no quotes.

Think of labeled containers in a kitchen. Flour, sugar and salt may look similar, but the labels tell you what each one is for. If you pour salt into the flour bin, the label is wrong but the damage is real. Likewise, treating text as a number produces nonsense or an error.

The type controls what Python allows. `10 + 5` gives `15`, but `"10" + "5"` joins the text and gives `"105"`. An ordering comparison such as `"18" > 18` is not meaningful and raises an error. Types also matter for storage, validation and display: an age should be stored as a number, an email address as text, and an account status as a boolean.

You can ask Python what type a value has:

```python
print(type("Harper"))
print(type(28))
print(type(98.6))
print(type(True))
```

The output says `<class 'str'>`, `<class 'int'>`, `<class 'float'>` and `<class 'bool'>`. We will use these four types to represent a person in the next step.
</details>

<details>
<summary>
Create a Python program that stores a person's name, age, email address and account status.
Display each value with a descriptive label.
</summary>

---

Create `practice/person.py`:

```python
name = "Harper"
age = 28
email = "harper@example.com"
account_active = True

print("Name:", name)
print("Age:", age)
print("Email:", email)
print("Account active:", account_active)
```

What each line does:

- `name = "Harper"` creates a **variable** named `name` and assigns it a string. The `=` means "store the value on the right under the name on the left"; it does not mean mathematical equality.
- `age = 28` stores an integer. There are no quotes because this value may be used in calculations.
- `email = "harper@example.com"` stores an email address as a string. The `@` and `.` are ordinary characters inside the text.
- `account_active = True` stores a boolean. `True` has a capital `T` and no quotes. A lowercase `true` is not a Python value and will cause an error.
- Each `print` call has a descriptive label followed by the value. The comma tells `print` to display both, with a space between them.

The labels are not decoration. If the output were only `Harper`, you would have to guess what the value meant. With the label, the output explains itself.

Save the file, make sure the virtual environment is active, and run it from the project root:

```bash
python practice/person.py
```

You should see:

```text
Name: Harper
Age: 28
Email: harper@example.com
Account active: True
```

Notice that the quotes do not appear in the output: they are part of the Python source, not part of the stored text. This program is a first model of a user record. In later sections we will add more fields and more than one person.
</details>

<details>
<summary>
Run the program and verify that each value displays correctly.
Demonstrate what happens when a number is accidentally treated as text.
</summary>

---

Run the program from the project root:

```bash
python practice/person.py
```

Check each line against the expected result:

- `Name: Harper` — the text appears without quotes.
- `Age: 28` — the number appears without quotes.
- `Email: harper@example.com` — the address is complete.
- `Account active: True` — the boolean has a capital `T`.

If all four lines match, the values have the types you intended.

Now make the common mistake. Change the age line to put the number in quotes:

```python
age = "28"
```

Save and run the program again. The `Age:` line still looks correct, because printing text displays the same characters. The type has changed, though. Add a calculation:

```python
print("Next year:", age + 1)
```

This produces a traceback ending with:

```text
TypeError: can only concatenate str (not "int") to str
```

Python is saying that `age` is a string and `1` is an integer, and `+` cannot mix them. The line number in the traceback points to the failing statement.

To diagnose it, print the type:

```python
print(type(age))
```

`<class 'str'>` confirms the cause. The fix is to remove the quotes so the value is an integer, or to convert it explicitly with `int(age) + 1`. The reverse mistake also happens: `"Age: " + 28` fails because one side is text and the other is a number.

Other common errors: a missing closing quote produces `SyntaxError: unterminated string literal`; a misspelled variable produces `NameError`; `true` instead of `True` produces `NameError: name 'true' is not defined`. When you can explain why `"28"` is not `28`, this section is complete.
</details>

### Section 19: Python decisions

<details>
<summary>
Explain conditional statements using if, elif and else.
Show how a program chooses between different actions.
</summary>

---

A **conditional statement** lets a program choose. It asks a question whose answer is true or false, then runs the matching block of code.

The three forms are:

- `if` runs its block only when a condition is true.
- `elif` means "else if": it is checked only when every earlier condition was false.
- `else` runs when none of the earlier conditions was true.

Conditions use comparisons: `==` means "is equal to", `!=` means "is not equal to", and `>`, `<`, `>=`, `<=` compare order. A single `=` assigns a value; `==` compares. Mixing them up is a common beginner error.

Python checks the conditions from top to bottom and runs the **first** true branch. The remaining branches are skipped, even if their conditions would also be true. The colon introduces the block, and the indentation shows which lines belong to it.

Think of a road that splits at a signpost. You read the first sign; if it matches, you take that road. Otherwise you read the next sign, and so on. You only take one road.

Here is an example that sorts a score into a letter grade:

```python
score = 85

if score >= 90:
    print("A")
elif score >= 80:
    print("B")
else:
    print("C")
```

`85` is not at least `90`, so the first block is skipped. It is at least `80`, so `B` prints, and the `else` is skipped. If the score were `95`, only `A` would print.

Conditionals matter because application behaviour is mostly decisions: is this person old enough, is this field empty, does this password match. They will appear in every program we write.
</details>

<details>
<summary>
Create a program that checks whether a user is old enough to access a fictional service.
Use simple conditions and explain the code.
</summary>

---

Create `practice/age_check.py`:

```python
MINIMUM_AGE = 18
age = 20

if age >= MINIMUM_AGE:
    print("Welcome. You may use the service.")
else:
    print("Sorry. You must be at least", MINIMUM_AGE, "to use the service.")
```

What each part does:

- `MINIMUM_AGE = 18` stores the rule in a named value. Names written in capital letters are a convention for **constants**: values we do not expect to change while the program runs. If the rule changes, we edit one line.
- `age = 20` simulates the age supplied by a user. We use a fixed value for now so the tests are repeatable; taking input comes later.
- `if age >= MINIMUM_AGE:` asks whether `age` is greater than or equal to the minimum. The colon marks the start of the block.
- The indented `print` runs only when the condition is true.
- `else:` catches every other case, and its indented block runs only when the condition is false.
- `print("Sorry. You must be at least", MINIMUM_AGE, "to use the service.")` displays three values. The commas become spaces in the output, so the number is inserted into the sentence.

Save the file and run it from the project root:

```bash
python practice/age_check.py
```

With `age = 20`, the condition is true and you should see:

```text
Welcome. You may use the service.
```

The important detail is `>=`, not `>`. The service allows someone who is exactly 18, so equality must count as old enough. We will test the boundary in the next step. If **both** messages appear, the `print` lines are outside the conditional; indent one under `if` and the other under `else`. If neither appears, check that you saved the file and that the `print` lines are indented, not commented out.
</details>

<details>
<summary>
Test the program with values above, below and equal to the required age.
Explain the expected output.
</summary>

---

Test three values. Each time, edit the `age` line, save, and run `python practice/age_check.py`.

**1. Above the minimum: `age = 21`.** The condition `21 >= 18` is true.

```text
Welcome. You may use the service.
```

**2. Below the minimum: `age = 16`.** The condition is false, so the `else` block runs.

```text
Sorry. You must be at least 18 to use the service.
```

**3. Exactly the minimum: `age = 18`.** The condition `18 >= 18` is true, so the welcome appears. This is the boundary case, and it is the one most likely to expose an off-by-one mistake.

If test 3 prints the rejection, your condition is probably `age > MINIMUM_AGE` rather than `>=`. Change it to `>=`: someone exactly at the required age is allowed.

Common errors and their diagnosis:

- **`SyntaxError: expected ':'`** — the colon is missing after `if` or `else`. The error message names the line.
- **`IndentationError: expected an indented block`** — the body is not indented. Indent consistently, using four spaces.
- **`TypeError: '>=' not supported between instances of 'str' and 'int'`** — the age has quotes. `"18"` is text. Remove the quotes or convert with `int(...)`.
- **`NameError: name 'age' is not defined`** — the variable is misspelled or assigned after it is used.

Success looks like all three outputs matching exactly, with `18` and `21` accepted and `16` rejected. Do not continue until the boundary case is correct; the same kind of comparison will control access rules throughout the application.
</details>

### Section 20: Python loops

<details>
<summary>
Explain what loops are.
Introduce for and while loops.
Use an everyday example of repeating a task.
</summary>

---

A **loop** repeats a block of instructions. Each trip through the block is called an **iteration**. Loops let us process many items without copying the same lines again and again.

There are two loops to know now.

A **`for` loop** repeats once for each item in a collection, such as a sequence of numbers or a list of names. On each pass, a **loop variable** takes the next item:

```python
for step in range(1, 4):
    print("Stir the sauce. Step", step)
```

`range(1, 4)` produces `1`, `2` and `3`; the ending value is not included. The loop body is indented. `step` is `1` on the first pass, `2` on the second and `3` on the third.

A **`while` loop** repeats as long as a condition remains true:

```python
spoonfuls = 1
while spoonfuls <= 3:
    print("Taste test", spoonfuls)
    spoonfuls = spoonfuls + 1
```

The condition is checked before each pass. Inside the body we change `spoonfuls`, so eventually `spoonfuls <= 3` becomes false and the loop stops. If we forgot that line, the condition would stay true forever — an **infinite loop**.

An everyday example: "wash each plate in the sink" is a `for` loop over the plates. "Stir the sauce until it thickens" is a `while` loop, because you repeat until a condition changes.

Use `for` when you have a known collection to walk through. Use `while` when you repeat until something becomes true or false. Both use a colon and an indented body. Loops matter because applications process lists of users and records; the next program will display five users with one loop instead of five copies of `print`.
</details>

<details>
<summary>
Create a program that displays a list of five users using a loop.
Explain how the loop processes each user.
</summary>

---

Create `practice/users_loop.py`:

```python
users = ["Harper", "Avery", "Jordan", "Sam", "Riley"]

for user in users:
    print("User:", user)
```

The first line creates a **list**: an ordered collection written with square brackets, with items separated by commas. This list holds five strings. We will study lists properly in a later section; for now, read it as one row of five names.

The second line is the loop. `for user in users:` means: take the first item from `users`, assign it to the variable `user`, run the indented body, then take the second item, and so on until every item has been used once. The loop variable is singular (`user`) because it holds one item at a time; the collection is plural (`users`).

Here is how the passes go:

1. `user` is `"Harper"`; `print` displays `User: Harper`.
2. `user` is `"Avery"`; `print` displays `User: Avery`.
3. `user` is `"Jordan"`; `print` displays `User: Jordan`.
4. `user` is `"Sam"`; `print` displays `User: Sam`.
5. `user` is `"Riley"`; `print` displays `User: Riley`.

The loop body contains one `print`, so it runs five times. The list is traversed in order, and the loop stops automatically after the last item. There is no counter to update and no condition that can stay true forever; this is one reason `for` is a good default when you already have a collection.

Save the file and run it from the project root:

```bash
python practice/users_loop.py
```

You should see five lines. If you add a sixth name to the list, the same loop will display six lines without any other change.
</details>

<details>
<summary>
Run the program and verify that every user is displayed once.
Explain what could cause an infinite loop.
</summary>

---

Run the program and compare the output with the expected result:

```text
User: Harper
User: Avery
User: Jordan
User: Sam
User: Riley
```

There should be exactly five lines, one per name, in the order the names appear in the list. No name should appear twice, and none should be missing. That proves the loop visited every item once.

An **infinite loop** is a loop whose stopping condition never becomes true. A `for` loop over a fixed list normally stops on its own. A `while` loop is the usual source. For example:

```python
count = 1
while count <= 5:
    print("User:", count)
```

This prints forever because `count` is never changed; the condition `count <= 5` remains true. Press Ctrl+C in the terminal to interrupt it. To fix it, add `count = count + 1` inside the loop, so the condition eventually becomes false. Always check that something inside a `while` loop moves it toward its stopping point.

Common errors in this exercise:

- **`NameError: name 'users' is not defined`** — the list is misspelled or defined after the loop.
- **`SyntaxError: expected ':'`** — the colon is missing after `for user in users`.
- **`IndentationError`** — the `print` line is not indented under the loop.
- **Only one line prints** — the `print` is outside the loop; it displays only the final value of `user`.
- **One long line prints** — commas are missing between the list items, so Python joins adjacent strings into one.
- **Output never stops** — you are running a `while` variant with no update; press Ctrl+C and find the missing change.

When you see exactly five correct lines, the loop is verified. This pattern will process every record in the command-line application later.
</details>

### Section 21: Python functions

<details>
<summary>
Explain functions and why they are useful.
Introduce function names, arguments, return values and function calls.
</summary>

---

A **function** is a named block of code that performs one task. You define it once, then call it whenever you need that task. Functions are how programs avoid repeating the same instructions and how they give a name to an idea.

The vocabulary:

- The **function name** is the label you use to call it, such as `double`.
- A **parameter** is a placeholder in the definition, such as `number`.
- An **argument** is the actual value supplied in a call, such as `5`.
- The **return value** is the result the function hands back.
- A **function call** is the name followed by parentheses containing arguments.

```python
def double(number):
    return number * 2


result = double(5)
print(result)
```

`def` starts the definition. The name comes next, then the parameters in parentheses, then a colon. The indented body runs when the function is called. `return` sends a value back to the caller. The call `double(5)` supplies the argument `5`, which becomes `number` inside the function; the returned `10` is stored in `result`.

A crucial distinction: **`print` displays a value; `return` gives a value back**. A function that only prints returns `None`, Python's way of saying "no value." You can print a return value, store it, or pass it to another function.

Think of a coffee machine: you put in coffee and water (arguments), press the button (call), and get coffee out (return value). The machine does not need to announce the result; it hands it to you.

Functions matter because they make code reusable, testable and easier to change. If the greeting format changes, you edit one function rather than every place that greets someone. Later, formatting names and validating emails will each become a function.
</details>

<details>
<summary>
Create functions that format a person's name, check whether an email field is empty and return a greeting.
Explain each function.
</summary>

---

Create `practice/greetings.py`:

```python
def format_name(first_name, last_name):
    return first_name + " " + last_name


def email_is_empty(email):
    return email.strip() == ""


def greeting(name):
    return "Hello, " + name + "!"


print(format_name("Harper", "Lee"))
print("Email empty:", email_is_empty("harper@example.com"))
print("Email empty:", email_is_empty("   "))
print(greeting("Harper"))
```

Each function has one job:

- **`format_name(first_name, last_name)`** takes two strings and returns one string with a space between them. The `+` operator joins strings; it does not add numbers here. Two parameters means the caller must supply two arguments.
- **`email_is_empty(email)`** checks whether an email field is blank. `email.strip()` removes spaces, tabs and newlines from both ends, so a field containing only spaces counts as empty. `== ""` compares the result with the empty string and returns `True` or `False`.
- **`greeting(name)`** returns a greeting. The commas and exclamation mark are string characters, not Python syntax.

The four lines at the bottom **call** the functions and print their **return values**. A call supplies arguments in the same order as the parameters. The function itself does not print; it returns a value, and `print` displays it. Keeping display out of the function makes the function reusable in places that need the value for something else.

Save and run from the project root:

```bash
python practice/greetings.py
```

Expected output:

```text
Harper Lee
Email empty: False
Email empty: True
Hello, Harper!
```

The third call passes three spaces, yet the result is `True`, because `strip()` removes them. That is the behaviour we want for a field a user may have left blank.
</details>

<details>
<summary>
Call each function with different values.
Show me how to recognize a correct return value and a missing return statement.
</summary>

---

Call each function with different values. Add these lines at the bottom of `practice/greetings.py`, save, and run it again:

```python
print(format_name("Avery", "Chen"))
print(format_name("Jordan", "Patel"))
print("Empty?", email_is_empty(""))
print("Empty?", email_is_empty("avery@example.com"))
print(greeting("Avery"))
print(greeting("Riley"))
```

Expected output:

```text
Avery Chen
Jordan Patel
Empty? True
Empty? False
Hello, Avery!
Hello, Riley!
```

A **correct return value** is a value you can store and reuse. For example:

```python
message = greeting("Avery")
print(message)
```

`message` holds `Hello, Avery!`; the function did its job and handed the value back.

Now see what a missing return looks like:

```python
def greeting_without_return(name):
    print("Hello, " + name + "!")


result = greeting_without_return("Harper")
print("Result:", result)
```

Expected output:

```text
Hello, Harper!
Result: None
```

The first line comes from the `print` inside the function. The second line shows `None`, because the function displayed a greeting but never **returned** one. `None` is Python's "no value." If you see it where you expected a result, look for a missing `return`, a `return` that is inside a branch that did not run, or `return print(...)`, which returns whatever `print` returns — also `None`.

Common errors:

- **`TypeError: format_name() missing 1 required positional argument`** — the call supplied too few arguments.
- **`NameError: name 'greeting' is not defined`** — the function is misspelled, defined after the call, or in a different file.
- **`SyntaxError: 'return' outside function`** — the `return` is not indented inside a function.
- **`AttributeError: 'NoneType' object has no attribute 'strip'`** — a value passed to `email_is_empty` was `None`, not text.

Success means every call prints the expected value, never `None`, and you can explain why.
</details>

### Section 22: Lists and dictionaries

<details>
<summary>
Explain Python lists and dictionaries.
Show how lists hold multiple items and dictionaries associate names with values.
</summary>

---

A **list** is an ordered collection of values written in square brackets. The position of an item is called its **index**, and indexes start at `0`. A list can grow, shrink and have its items replaced.

A **dictionary** is a collection of **key-value pairs** written in curly braces. Each key is a label, and the value is what that label points to. You look up a value by its key rather than by position.

```python
colors = ["red", "green", "blue"]
person = {"name": "Harper", "age": 28, "active": True}

print(colors[0])
print(person["name"])
print(len(colors))
```

`colors[0]` is `"red"`; the first item sits at index `0`. `person["name"]` is `"Harper"`; the key `"name"` finds the value. `len(colors)` returns `3`, the number of items. Asking for an index that does not exist raises `IndexError`; asking for a missing key raises `KeyError`.

Think of a list as a row of numbered lockers: the number identifies the compartment. A dictionary is a chest of labeled drawers: "name" and "age" tell you what is inside, and the labels do not move when you add another drawer. Keys must be unique within one dictionary; if you reuse a key, you overwrite its value.

Why both? A list is right for "many of the same thing": many users, many records, many error messages. A dictionary is right for "one thing with named parts": one user's name, age, email and status. Combine them and you can represent a collection of records: a list of dictionaries, one dictionary per user.

That combination is how our application will hold users: a list named `users`, where each item is a dictionary with keys such as `"name"`, `"email"` and `"active"`. The list provides the collection; each dictionary provides the named fields. The next step builds exactly that and shows how to add, find and update one record.
</details>

<details>
<summary>
Create a list of dictionaries representing five users.
Demonstrate adding a user, finding a user and updating a user's information.
</summary>

---

Create `practice/users_list.py`:

```python
users = [
    {"name": "Harper", "age": 28, "email": "harper@example.com", "active": True},
    {"name": "Avery", "age": 34, "email": "avery@example.com", "active": True},
    {"name": "Jordan", "age": 41, "email": "jordan@example.com", "active": False},
    {"name": "Sam", "age": 25, "email": "sam@example.com", "active": True},
    {"name": "Riley", "age": 30, "email": "riley@example.com", "active": False},
]

print("First user:", users[0]["name"])

new_user = {"name": "Casey", "age": 22, "email": "casey@example.com", "active": True}
users.append(new_user)
print("Added:", new_user["name"])

for user in users:
    if user["email"] == "jordan@example.com":
        print("Found:", user["name"])

for user in users:
    if user["email"] == "sam@example.com":
        user["age"] = 26
        print("Updated:", user["name"], "is now", user["age"])

for user in users:
    print(user["name"], "-", user["email"], "-", user["age"])
```

The `users` list holds five dictionaries. Each dictionary is one record with named fields, so you do not have to remember that position 0 is the name and position 1 is the age.

- `users[0]["name"]` first selects the dictionary at index `0`, then looks up its `"name"` key.
- `users.append(new_user)` adds a dictionary to the end of the list. `append` is a list method: a function that belongs to a particular list.
- The first loop **finds** a user by comparing each record's `"email"` with a known address. Email is a better lookup key than name because two people can share a name.
- The second loop **updates** Sam's record. `user["age"] = 26` changes the dictionary in the list, because `user` refers to that dictionary. Reassigning `user = {...}` would only change the loop variable and leave the list untouched.
- The final loop displays every record, making the addition and update visible.

Save and run from the project root with `python practice/users_list.py`. The output is checked in the next step.
</details>

<details>
<summary>
Run the program and verify that additions and updates produce the expected results.
</summary>

---

Run from the project root:

```bash
python practice/users_list.py
```

Expected output:

```text
First user: Harper
Added: Casey
Found: Jordan
Updated: Sam is now 26
Harper - harper@example.com - 28
Avery - avery@example.com - 34
Jordan - jordan@example.com - 41
Sam - sam@example.com - 26
Riley - riley@example.com - 30
Casey - casey@example.com - 22
```

Check these facts:

- **Read:** the first line is `First user: Harper`, and the `Found: Jordan` line proves the email lookup worked.
- **Create:** `Casey` appears once, at the end, because `append` adds to the end.
- **Update:** Sam's age is `26`, not `25`; every other age is unchanged.
- **Unchanged fields:** Jordan remains age `41` and inactive, and all emails are intact.

To count the records, add `print("Number of users:", len(users))` and expect `6`.

Common errors:

- **`IndexError: list index out of range`** — the list has five items before the addition, so valid indexes are `0` to `4`. `users[5]` fails until Casey is appended.
- **`KeyError: 'nmae'`** — a key is misspelled. Keys are case-sensitive; `"Name"` is not `"name"`.
- **`AttributeError: 'list' object has no attribute 'add'`** — use `append` for lists, not `add`.
- **`TypeError: list indices must be integers or slices, not str`** — you wrote `users["name"]`; first select a dictionary with a number, then use the key: `users[0]["name"]`.
- **The update does not appear** — you reassigned the loop variable or printed a copy. Change the dictionary field itself with `user["age"] = 26`.
- **`SyntaxError`** — a comma, quote or brace is missing in one of the dictionaries. The error line is a good guide.

When all four facts above hold, additions and updates are verified.
</details>

### Section 23: Python modules

<details>
<summary>
Explain Python modules.
Explain how functions can be placed in separate files and imported into another file.
</summary>

---

A **module** is simply a Python file whose contents another file can use. Instead of defining every function in the main program, we put related functions in a module and **import** them where needed.

There are two import forms. If the file is named `greetings.py`:

```python
import greetings

print(greetings.greeting("Harper"))
```

`import greetings` loads the module and makes it available under the name `greetings`. The dot notation selects one of its functions. This keeps the names grouped, so it is always clear where `greeting` came from.

The other form brings selected names directly into the current file:

```python
from greetings import greeting

print(greeting("Harper"))
```

Both work. The second is shorter; the first avoids name clashes when two modules contain functions with the same name.

The module name is the filename **without** the `.py` extension. `import greetings` means "find `greetings.py`." Python looks first in the folder of the script being run and in the current search path, then among installed packages. That is why two files that belong together should sit in the same folder.

Think of a module as a labeled drawer in a toolbox. Importing opens the drawer; dot notation picks one tool. Without drawers, every tool would be loose on the bench and easy to confuse.

Two consequences matter. First, importing runs the module's top-level code once, so a module should contain definitions, not test output. Second, modules let us reuse tested functions and keep files short. The functions we wrote in `practice/greetings.py` are already a module; we just need a second file to import them.
</details>

<details>
<summary>
Create two Python files.
Put a few reusable functions in one file and import them into the other.
Explain the import statement.
</summary>

---

We will use two files in `practice/`: `greetings.py`, which holds the reusable functions, and `use_greetings.py`, which imports and calls them.

**Step 1.** Open `practice/greetings.py` from Section 21. Keep the three function definitions and delete all the test `print` calls at the bottom. Save. A module's top-level statements run when it is imported, so those test calls would print every time another file imports the module. The functions themselves are unchanged.

**Step 2.** Create `practice/use_greetings.py`:

```python
from greetings import format_name, email_is_empty, greeting

print(format_name("Avery", "Chen"))
print("Email empty?", email_is_empty("   "))
print(greeting("Avery"))
```

The first line is the **import statement**. Read it as: from the module named `greetings` (the file `greetings.py` in the same folder), bring the names `format_name`, `email_is_empty` and `greeting` into this file. Once imported, they are called exactly as if they had been defined here. There is no `.py` in the import, and the names must match the function names exactly.

An alternative is `import greetings`, then `greetings.greeting("Avery")`. The `from ... import ...` form is shorter; the `import ...` form keeps the module name visible. We use the shorter form here.

When `use_greetings.py` runs, Python reads the import first, finds `greetings.py`, executes its definitions (which do not print anything), and returns. Then the three calls run in order.

Save both files and run from the project root:

```bash
python practice/use_greetings.py
```

You should see:

```text
Avery Chen
Email empty? True
Hello, Avery!
```

Python may create a `__pycache__` folder beside the files. It holds compiled bytecode for speed; it is generated, harmless, and already ignored by Git.
</details>

<details>
<summary>
Run the main file and verify that the imported functions work.
Explain common import-path errors.
</summary>

---

Run:

```bash
python practice/use_greetings.py
```

Expected output:

```text
Avery Chen
Email empty? True
Hello, Avery!
```

Change the arguments and add a call or two to prove the imported functions really work: for example, `print(format_name("Harper", "Lee"))` should print `Harper Lee`, and `print(email_is_empty(""))` should print `True`. The functions behave the same as they did in their original file.

Common import errors and how to diagnose them:

- **`ModuleNotFoundError: No module named 'greetings'`** — Python cannot find `greetings.py`. Check that both files are in `practice/`, that the filename is exactly `greetings.py` (not `greetings.txt` or `greetings.py.txt`), and that you are running `practice/use_greetings.py`. The import uses the name without `.py`.
- **`ImportError: cannot import name 'greeting' from 'greetings'`** — the module was found, but it has no function with that exact spelling. Names are case-sensitive. Compare the import list with the `def` lines.
- **`AttributeError: module 'greetings' has no attribute 'greet'`** — with `import greetings`, you misspelled the function after the dot.
- **A different `greetings.py` is loaded** — Python searches the script's folder and installed locations. Avoid naming your files after standard modules such as `random.py`, `json.py` or `os.py`; those names can shadow real modules.
- **`SyntaxError` in `greetings.py`** — the traceback names the module and line. Fix that file, save, and rerun; the error appears when the import loads it.
- **Old output after an edit** — save the edited file. Python usually notices the newer source; if not, restart the program.

Success means the three expected lines appear, extra calls use the imported functions correctly, and no import error appears.
</details>

### Section 24: Python error handling

<details>
<summary>
Explain Python errors and exceptions.
Introduce try, except and finally.
Explain why programs should handle expected errors gracefully.
</summary>

---

An **error** is a problem that prevents a program from doing what was intended. An **exception** is Python's way of reporting a problem while the program is running. It has a **type**, such as `ValueError` or `TypeError`, and a message explaining what went wrong. A **traceback** is the report that shows the chain of calls and the line where the exception occurred.

Two broad kinds matter:

- **Syntax errors** are found before the program runs, because Python cannot understand the code.
- **Runtime exceptions** happen while the program is running, often because of data: a missing file, text where a number was expected, a network failure.

The tools for runtime exceptions are `try`, `except` and `finally`.

```python
try:
    number = int("hello")
except ValueError:
    print("That was not a number.")
finally:
    print("Check finished.")
```

The **`try`** block holds the code that might fail. The **`except`** block runs only if that particular exception occurs. The **`finally`** block runs whether it succeeded or failed. This example prints the friendly message and the final message, and the program continues instead of crashing.

Think of `try` as a safety net under a trapeze: you hope not to need it, but if the risky move fails, the show continues. `finally` is the stagehand who resets the equipment no matter how the act went.

Why handle expected errors? Users mistype, files go missing and services fail. A clear message lets someone correct the problem; an unhandled traceback looks broken and loses their work. But do not catch everything: catch the specific exception you can fix, and let unexpected bugs surface. A bare `except:` can hide real problems.
</details>

<details>
<summary>
Create a program that asks for a number and handles invalid input without crashing.
Explain how the error-handling code works.
</summary>

---

Create `practice/number_input.py`:

```python
text = input("Enter a whole number: ")

try:
    number = int(text)
    print("You entered:", number)
except ValueError:
    print("That is not a whole number.")
finally:
    print("Input check finished.")
```

How it works:

- `input("Enter a whole number: ")` displays the prompt and waits. Whatever the person types is returned as a **string**, even if it looks like a number. The prompt is only a label; it does not enforce anything.
- `int(text)` tries to convert that string to an integer. `"42"` becomes the number `42`.
- The conversion and the success `print` are inside the `try` block. If the conversion succeeds, both lines run. If it fails, the success line is skipped.
- `"hello"` and the empty string `""` cannot be converted; `int` raises `ValueError`. The `except ValueError:` block catches that specific exception and prints a friendly message. The program continues normally.
- `finally` runs in every case, success or failure. It is a good place to report cleanup or completion.

The indentation is what places each statement inside its block. The `except` must name the exception type; `ValueError` is the one raised by an invalid conversion.

Save the file and run it from the project root:

```bash
python practice/number_input.py
```

Type `42` and press Enter. You should see:

```text
Enter a whole number: 42
You entered: 42
Input check finished.
```

Run it again, type `hello`, and the friendly message appears instead of a traceback. The program checks one input and then ends; later we will repeat the prompt inside a loop. For now, the important evidence is that bad input does not crash the program.
</details>

<details>
<summary>
Test valid input, invalid text and empty input.
Explain the expected result in each case.
</summary>

---

Run `python practice/number_input.py` three times, once for each case.

**1. Valid input: `42`.**

```text
Enter a whole number: 42
You entered: 42
Input check finished.
```

The conversion succeeds; the success message and the `finally` message both appear.

**2. Invalid text: `hello`.**

```text
Enter a whole number: hello
That is not a whole number.
Input check finished.
```

`int("hello")` raises `ValueError`. The `except` block catches it, so there is no traceback and the program continues to `finally`.

**3. Empty input: press Enter without typing anything.**

```text
Enter a whole number: 
That is not a whole number.
Input check finished.
```

An empty string is still a string; it simply cannot be converted to an integer, so it follows the same path as `hello`. Pressing Enter is not the same as ending the input stream; that would raise `EOFError`, which this program does not handle.

Common errors:

- **A `ValueError` traceback still appears** — `int(text)` is outside the `try`, or not indented inside it. Indent it.
- **`NameError: name 'valueerror' is not defined`** — Python is case-sensitive; write `ValueError`.
- **`IndentationError: expected an indented block`** — the statements after `try:`, `except` or `finally:` are not indented.
- **`SyntaxError: expected ':'`** — a colon is missing after `try`, `except ValueError` or `finally`.
- **Invalid text is accepted** — you assigned `number = text` instead of converting with `int(text)`.
- **`except Exception:` catches everything** — it may work, but it hides unrelated bugs. Catch the specific exception you expect.

Success means all three cases produce the messages shown, with no traceback and the `finally` line present every time.
</details>

### Section 25: Reading and writing files

<details>
<summary>
Explain how Python reads and writes files.
Introduce file paths, opening files, reading contents and saving contents.
</summary>

---

Variables disappear when a program ends. A **file** is data stored on disk that survives after the program stops, so it is how we keep information between runs.

A **file path** says where the file lives. An **absolute path** starts at the filesystem root, such as `/Users/harper/my-application/data/person.txt`. A **relative path** starts from the **current working directory**, such as `data/person.txt`. If you run a program from `my-application`, that relative path means `my-application/data/person.txt`; from another folder, it means somewhere else. Python accepts forward slashes on Windows too, so `data/person.txt` is portable and clear.

To work with a file, you **open** it, use it, and close it. Python's `with` statement closes the file automatically, even if something fails:

```python
with open("data/person.txt", "w", encoding="utf-8") as file:
    file.write("Harper Lee")

with open("data/person.txt", "r", encoding="utf-8") as file:
    contents = file.read()

print(contents)
```

`open` takes the path and a **mode**. `"w"` means write: it creates the file or replaces its contents. `"r"` means read: the file must already exist. `"a"` appends to the end. The `as file` part gives the open file a name. `file.write(...)` writes text; `file.read()` returns the whole contents as one string. `encoding="utf-8"` keeps accented and international characters intact.

Think of `with` as borrowing a library book: you use it and it is returned automatically, even if you leave early. Without `with`, you must remember to close the file, and a failure can leave it open.

Files raise useful exceptions: `FileNotFoundError` if the path is wrong or the file is missing, `PermissionError` if you may not read or write it, and `UnicodeDecodeError` if the encoding does not match. We will see these in practice next.
</details>

<details>
<summary>
Create a program that writes a person's name to a text file and then reads it back.
Explain the file operations.
</summary>

---

First create a folder for data files. From the project root:

**macOS or Linux:**

```bash
mkdir data
```

**Windows PowerShell:**

```powershell
New-Item -ItemType Directory data
```

Now create `practice/write_read.py`:

```python
name = "Harper Lee"

with open("data/person.txt", "w", encoding="utf-8") as file:
    file.write(name)

with open("data/person.txt", "r", encoding="utf-8") as file:
    saved_name = file.read()

print("Saved name:", saved_name)
```

The operations happen in order:

1. `name = "Harper Lee"` stores the text we want to save.
2. The first `open` uses the relative path `data/person.txt`: the `data` folder inside the current working directory, and a file named `person.txt`. Mode `"w"` creates the file, or empties it if it already exists.
3. `as file` names the open file object. `file.write(name)` writes the characters of the string. It does **not** add quotes or a newline; those would have to be part of the string.
4. The `with` block ends, so Python flushes the text to disk and closes the file.
5. The second `open` uses `"r"` and the same path. Reading requires the file to exist, and it does because the previous block created it.
6. `file.read()` returns the entire contents as a string, which we store in `saved_name`.
7. `print` displays the result with a label.

Saving and closing before reading matters: it guarantees the bytes are on disk, not waiting in memory.

Run from the **project root**:

```bash
python practice/write_read.py
```

Expected output:

```text
Saved name: Harper Lee
```

The file `data/person.txt` should contain exactly `Harper Lee`, with no quotes. If you run the script from inside `practice/`, the relative path points at `practice/data/person.txt`, which does not exist; that is the most common path error here.
</details>

<details>
<summary>
Run the program and verify that the file is created and contains the expected information.
Explain what happens if the file cannot be found.
</summary>

---

Run the program, then verify the file itself:

1. Run `python practice/write_read.py`. Expected output: `Saved name: Harper Lee`.
2. List the data folder: `ls data` (macOS/Linux) or `Get-ChildItem data` (PowerShell). You should see `person.txt`.
3. Show the contents: `cat data/person.txt` or `Get-Content data\person.txt`. It should print `Harper Lee` with no quotes and no extra text.
4. In VS Code, open `data/person.txt` directly. It should show the same name.
5. Change `name` to `"Avery Chen"`, save, and rerun. Both the output and the file should show the new value, proving that `"w"` replaced the old contents.

Now see what a missing file does. Temporarily change the second `open` path to `data/missing.txt`, save, and run. The traceback ends with:

```text
FileNotFoundError: [Errno 2] No such file or directory: 'data/missing.txt'
```

Change it back afterward. The last line is the message to read first; the lines above it show the path and the line number in your program.

Why it happens:

- The file does not exist, or the name is misspelled.
- The current working directory is wrong, so a relative path points elsewhere. Run `pwd` or `Get-Location` and compare.
- The `data` folder is missing. `open` creates files, not directories; create the folder first.
- When **writing**, the same `FileNotFoundError` can occur if the parent folder does not exist.

Other common errors: `PermissionError` means the folder or file is not writable; `UnicodeDecodeError` means the file was saved with a different encoding; `ValueError: I/O operation on closed file` means you used `file` after its `with` block ended.

Success means the output matches, the file exists with exactly the expected text, and you can explain why a missing path raises `FileNotFoundError`.
</details>

### Section 26: Input validation

<details>
<summary>
Explain why programs must validate information supplied by users.
Introduce required fields, allowed values and basic email validation.
</summary>

---

**Validation** means checking information supplied by a user before the program relies on it. A program can never assume that input is complete, correctly typed or sensible. Users mistype, leave fields blank, paste the wrong text or send deliberately hostile values.

Three kinds of check matter now:

- A **required field** must be present and must not be empty. An email made only of spaces is effectively empty, so trim surrounding whitespace before testing.
- **Allowed values** restrict a field to a known set. If a role must be `"member"` or `"admin"`, anything else is rejected.
- **Basic email validation** checks the shape: there must be an `@`, text before it and after it, and usually a dot in the domain. This catches obvious typos such as a missing `@`.

Validation belongs in the program that stores or uses the data, not only in the form the user sees. The form is a convenience; the program is the gatekeeper. Think of a receptionist who checks that a form is complete before passing it to the doctor. Checking early gives a clear message while the person can still fix it, rather than failing later with a confusing error.

Good validation also means good messages. Say which field is wrong and what is expected; do not just say "invalid input." Report all problems at once when possible, so the user does not fix one field only to discover another.

A warning about email checks: a format check cannot prove that an address exists. It can accept addresses that are not real and reject unusual addresses that are real. The only reliable proof is sending a message that the person must confirm. Validation reduces mistakes; it does not establish truth.

We will write a small function that returns a list of problems, with an empty list meaning the record passed.
</details>

<details>
<summary>
Create a Python function that checks whether a registration record contains a name and a valid-looking email address.
Explain the limitations of simple email validation.
</summary>

---

Create `practice/validate_registration.py`:

```python
def validate_registration(record):
    problems = []

    name = record.get("name", "").strip()
    email = record.get("email", "").strip()

    if name == "":
        problems.append("Name is required.")

    if email == "":
        problems.append("Email is required.")
    elif "@" not in email or "." not in email:
        problems.append("Email must look like name@example.com.")

    return problems


record = {"name": "Harper Lee", "email": "harper@example.com"}
print(validate_registration(record))
```

How it works:

- The function takes one dictionary, `record`. A registration record is a natural use for named fields.
- `record.get("name", "")` returns the value for `"name"`, or an empty string if the key is missing. This avoids a `KeyError` when a field is absent. The same applies to `"email"`.
- `.strip()` removes spaces and tabs from both ends. A name of `"   "` becomes `""` and counts as missing.
- `problems` starts as an empty list. Each `append` adds one message; the list grows only when something is wrong.
- The first `if` checks the name. The second checks the email: an empty email gets the "required" message, and `elif` means the format check runs only when the email is not empty.
- `"@" not in email` is true when the `@` character is absent. `or` means the condition is true if either part is true; the `"."` check catches a missing dot. `in` works on strings by looking for a substring.
- `return problems` gives back the list. `[]` means no problems were found, so the record is valid.

Save and run it from the project root. The example should print `[]`.

Limitations of this validation:

- It only checks for the **presence** of `@` and `.`. It accepts `a@@b.c`, `a@.`, `a@b.` and addresses with spaces inside.
- It does not prove the mailbox exists. Only a confirmation email can do that.
- It does not check the length or content of the name.
- It assumes both values are strings. A `None` or a number causes an error.
- It does not check whether the email is already registered.

This is a useful first filter, not a guarantee.
</details>

<details>
<summary>
Test valid information, missing information and incorrectly formatted email addresses.
Show the expected results.
</summary>

---

Add these test calls to `practice/validate_registration.py`, save, and run it:

```python
print(validate_registration({"name": "Harper Lee", "email": "harper@example.com"}))
print(validate_registration({"name": "", "email": "harper@example.com"}))
print(validate_registration({"name": "Harper Lee", "email": ""}))
print(validate_registration({"name": "Harper Lee", "email": "harper.example.com"}))
print(validate_registration({"email": "harper@example.com"}))
print(validate_registration({"name": "Harper Lee"}))
print(validate_registration({}))
```

Expected output:

```text
[]
['Name is required.']
['Email is required.']
['Email must look like name@example.com.']
['Name is required.']
['Email is required.']
['Name is required.', 'Email is required.']
```

Read the results like this:

- **Valid information** returns `[]`, an empty list. There are no problems.
- **Missing name** returns one message. A missing key and an empty string behave the same because `get` supplies `""`.
- **Missing email** returns the required message.
- **Incorrectly formatted email** such as `harper.example.com` returns the format message.
- **Both missing** returns both messages, in the order the checks run.

Common errors and diagnoses:

- **`AttributeError: 'NoneType' object has no attribute 'strip'`** — a value is `None`. `get` returns `None` when the key exists with that value, and `None.strip()` fails. Ensure fields are strings.
- **`KeyError: 'name'`** — you used `record["name"]` instead of `record.get("name", "")`; a missing key then raises.
- **`TypeError: argument of type 'int' is not iterable`** — the email value is a number, so `"@" not in email` fails. Convert or reject non-strings.
- **The function prints `None`** — the `return problems` line is missing.
- **An empty email gets two messages** — you used `if` instead of `elif` for the format check.
- **`NameError`** — the function is misspelled or defined after the call.

Success means every case returns exactly the expected list without crashing. Remember the limitation: these checks catch format mistakes, not whether an address is real.
</details>

### Section 27: Build a command-line application

<details>
<summary>
Explain CRUD operations: Create, Read, Update and Delete.
Explain why most information-management applications need these four operations.
</summary>

---

**CRUD** stands for **Create, Read, Update and Delete**: the four basic things a program can do with a stored record.

- **Create** adds a new record. In a user list, this is "Add a user."
- **Read** retrieves records so a person can see them. This can mean listing all records or finding one by a field.
- **Update** changes fields in an existing record, such as correcting an email address.
- **Delete** removes a record that is wrong or no longer needed.

Think of an address book. You add a new contact (Create), look up a phone number (Read), change an address after someone moves (Update), and remove a contact you no longer need (Delete). Remove any one operation and the address book stops being useful: you could not add new people, could not find anyone, would keep wrong information forever, or would be stuck with duplicates.

Most information-management applications are variations on this pattern because they manage collections of records. A task list, a patient register, an inventory and a customer database all need the same four operations, even though the fields differ. The operations also give us a natural way to plan features and permissions: who may create, view, edit or delete? Some users may read but not delete.

For now, a **record** is a dictionary with named fields and the **collection** is a list of those dictionaries. Later the list will be replaced by storage that survives restarts, but the four operations will remain the same.

Our menu maps directly onto CRUD:

| Operation | Menu option | Function |
|---|---|---|
| Create | Add a user | `add_user` |
| Read | View all users | `view_users` |
| Update | Edit a user | `edit_user` |
| Delete | Delete a user | `delete_user` |

That mapping is the design of the next program.
</details>

<details>
<summary>
Build a small command-line application that allows someone to add, view, edit and delete records.
Use lists, dictionaries, functions and loops.
Keep the code beginner-friendly.
</summary>

---

Create `practice/crud_app.py`:

```python
users = []


def show_menu():
    print()
    print("1. Add a user")
    print("2. View all users")
    print("3. Edit a user")
    print("4. Delete a user")
    print("5. Quit")


def add_user():
    name = input("Name: ").strip()

    if name == "":
        print("Name is required.")
        return

    email = input("Email: ").strip()

    if email == "":
        print("Email is required.")
        return

    users.append({"name": name, "email": email})
    print("User added.")


def view_users():
    if len(users) == 0:
        print("No users yet.")
        return

    number = 1
    for user in users:
        print(number, "-", user["name"], "-", user["email"])
        number = number + 1


def find_user(number):
    index = number - 1

    if index < 0 or index >= len(users):
        return None

    return users[index]


def edit_user():
    view_users()

    if len(users) == 0:
        return

    text = input("Number of the user to edit: ").strip()

    try:
        number = int(text)
    except ValueError:
        print("Please enter a number.")
        return

    user = find_user(number)

    if user is None:
        print("No user with that number.")
        return

    new_name = input("New name (leave blank to keep " + user["name"] + "): ").strip()
    new_email = input("New email (leave blank to keep " + user["email"] + "): ").strip()

    if new_name != "":
        user["name"] = new_name

    if new_email != "":
        user["email"] = new_email

    print("User updated.")


def delete_user():
    view_users()

    if len(users) == 0:
        return

    text = input("Number of the user to delete: ").strip()

    try:
        number = int(text)
    except ValueError:
        print("Please enter a number.")
        return

    user = find_user(number)

    if user is None:
        print("No user with that number.")
        return

    users.remove(user)
    print("User deleted.")


while True:
    show_menu()
    choice = input("Choose an option: ").strip()

    if choice == "1":
        add_user()
    elif choice == "2":
        view_users()
    elif choice == "3":
        edit_user()
    elif choice == "4":
        delete_user()
    elif choice == "5":
        print("Goodbye.")
        break
    else:
        print("Please choose 1, 2, 3, 4 or 5.")
```

The program is one list of dictionaries plus one function per operation.

- `users` is the in-memory collection. Every function uses the same list, so changes are shared.
- `show_menu` prints the five choices.
- `add_user` reads a name and email, strips surrounding spaces, rejects empty values, and appends a new dictionary. `return` with no value stops the function early.
- `view_users` handles an empty list, then numbers the records from 1 using a counter. Humans count from 1; Python lists start at 0.
- `find_user` converts the chosen number to a list index by subtracting 1. It checks the bounds and returns `None` for an invalid number instead of crashing.
- `edit_user` shows the records, asks which one, converts the answer with `int` inside `try`/`except`, finds the record, and changes only the fields that were not left blank.
- `delete_user` uses the same selection pattern and removes the chosen dictionary with `users.remove`.
- The `while True` loop repeats the menu until the person chooses `5`; `break` leaves the loop. Invalid menu choices print a message and loop again.

Save and run from the project root:

```bash
python practice/crud_app.py
```

The data lives only in memory, so it disappears when you quit. That is expected at this stage; the commands in the next step test the whole flow in one session. We are also not applying the full email-format check from Section 26 here, to keep the program focused. You can add it to `add_user` later.
</details>

<details>
<summary>
Provide a complete test sequence demonstrating all four operations.
Explain the expected output after each action.
</summary>

---

Run `python practice/crud_app.py`. The menu is printed before every choice; it is:

```text
1. Add a user
2. View all users
3. Edit a user
4. Delete a user
5. Quit
```

Here is one complete session. Blank lines between actions come from the `print()` at the start of `show_menu`. The five menu lines are repeated before every `Choose an option:` prompt; the repeated copies are omitted below only to keep the transcript readable.

**1. Read an empty collection.**

```text
Choose an option: 2
No users yet.
```

This proves the empty case is handled without an `IndexError`.

**2. Create two records.**

```text
Choose an option: 1
Name: Harper Lee
Email: harper@example.com
User added.

Choose an option: 1
Name: Avery Chen
Email: avery@example.com
User added.
```

Each `User added.` confirms an append.

**3. Read the collection.**

```text
Choose an option: 2
1 - Harper Lee - harper@example.com
2 - Avery Chen - avery@example.com
```

The numbering starts at 1 and matches the current order.

**4. Update one record.**

```text
Choose an option: 3
1 - Harper Lee - harper@example.com
2 - Avery Chen - avery@example.com
Number of the user to edit: 2
New name (leave blank to keep Avery Chen): 
New email (leave blank to keep avery@example.com): avery.chen@example.com
User updated.
```

The blank name keeps `Avery Chen`; only the email changes.

**5. Read again to confirm the change.**

```text
Choose an option: 2
1 - Harper Lee - harper@example.com
2 - Avery Chen - avery.chen@example.com
```

**6. Delete a record.**

```text
Choose an option: 4
1 - Harper Lee - harper@example.com
2 - Avery Chen - avery.chen@example.com
Number of the user to delete: 1
User deleted.
```

**7. Read again.**

```text
Choose an option: 2
1 - Avery Chen - avery.chen@example.com
```

Avery is now number 1 because deleting the first record shifted the remaining one. Always view again after a deletion before choosing a number.

**8. Invalid inputs.**

```text
Choose an option: 4
1 - Avery Chen - avery.chen@example.com
Number of the user to delete: 99
No user with that number.

Choose an option: 3
1 - Avery Chen - avery.chen@example.com
Number of the user to edit: two
Please enter a number.

Choose an option: 1
Name: 
Name is required.

Choose an option: 9
Please choose 1, 2, 3, 4 or 5.
```

None of these should produce a traceback.

**9. Quit.**

```text
Choose an option: 5
Goodbye.
```

The program ends and the terminal prompt returns. The records disappear because they were only in memory.

Common errors:

- **The menu never appears** — the `while True` loop is missing or not at the top level. Functions must be defined before the loop starts.
- **`NameError: name 'users' is not defined`** — the `users = []` line is missing or indented inside a function.
- **`IndentationError` or `SyntaxError: expected ':'`** — a function body or `if` block is malformed; the traceback names the line.
- **A `ValueError` traceback after entering a number** — `int(text)` is not inside the `try`, or the exception name is misspelled.
- **`IndexError`** — the bounds check in `find_user` is missing or wrong.
- **The wrong record is edited or deleted** — numbers shift after a deletion; view the list again before choosing.
- **Changes vanish after quitting** — expected: the list is in memory only.
- **The menu seems stuck** — `while True` is intentional; it repeats until you choose 5 or press Ctrl+C.

Success means all four operations work in one session, invalid choices produce friendly messages, and no traceback appears. That completes the command-line application and Phase 3.
</details>

### Section 28: Debugging Python programs

<details>
<summary>
Explain how to read a Python traceback.
Introduce syntax, name, type, indentation and file-not-found errors.
Show a small broken program and explain how to find the failing line.
</summary>

---

A **traceback** is Python's report of an error. It looks intimidating because it is printed in a fixed order, but it is meant to be read from the bottom up.

**Start at the last line.** It names the exception and gives its message, such as `NameError: name 'totl' is not defined`. That is what went wrong.

**Walk upward one frame at a time.** The first lines show where the program was called from, then where that function called another, and so on. The phrase `most recent call last` means the last frame, just above the exception line, is where the error actually occurred: it gives the file, the line number and the source line.

**Find the file and line.** Open the file at that number and compare the source line with the message. Sometimes the reported line only *reveals* a problem that began earlier.

A small example:

```python
# total.py
def total(prices):
    result = 0
    for price in prices:
        result += price
    return result


def main():
    prices = [3, 5, 8]
    print("Total:", totl(prices))


main()
```

Running it prints:

```text
Traceback (most recent call last):
  File "total.py", line 14, in <module>
    main()
  File "total.py", line 11, in main
    print("Total:", totl(prices))
                      ^^^^
NameError: name 'totl' is not defined
```

Read the last line first: a `NameError` for `totl`. The frame above names `total.py`, line 11, and the caret points at `totl`. The earlier frame shows that line 14 called `main()`, which is how the program got there. The mistake is a misspelling of `total`.

Common error families:

- **`SyntaxError`** means Python could not parse the file, so nothing ran. The caret and line number show where the parser gave up; the real cause is often on the line just before, such as a missing `)`.
- **`IndentationError`** is a syntax error about spacing: an unexpected indent, or a missing indented block after `if`, `for`, `def` or `try`.
- **`NameError`** means a name was used before it was assigned, misspelled, or referenced outside the scope where it exists.
- **`TypeError`** means an operation received the wrong kind of value, for example `"3" + 3` or calling a function with the wrong number of arguments.
- **`FileNotFoundError`** means the path did not exist from the program's current working directory. Print the absolute path with `os.path.abspath(path)` and compare it with where the file actually is.

The habit that matters: read the last line, then the deepest frame, then the source line. Do not scroll to the top and start guessing.
</details>

<details>
<summary>
Give me a small program with three deliberate bugs.
Show how to use the traceback and print statements to find and fix one bug at a time.
</summary>

---

This program reads scores from a file, prints them and computes the average. It contains three bugs, but the first one hides the other two.

Create `report.py`:

```python
def read_scores(path):
    with open(path) as reader:
        lines = reader.read().splitlines()
    return lines


def average(values):
    total = 0
    for value in values:
        total += value
    return total / len(value)


def main():
    scores = read_scores("scores.txt")[1:]
    print("Scores:", scores)
    print("Average:", average(scores))


main()
```

Create `scores.txt`:

```text
80
92
75
88
```

**Bug 1: wrong types.** Run `python report.py`:

```text
Traceback (most recent call last):
  File "report.py", line 20, in <module>
    main()
  File "report.py", line 17, in main
    print("Average:", average(scores))
  File "report.py", line 10, in average
    total += value
TypeError: unsupported operand type(s) for +=: 'int' and 'str'
```

The last line names a `TypeError`; the deepest frame is line 10. The message says an `int` and a `str` cannot be added. Add one temporary print just before the loop:

```python
print("values:", values)
```

Expected: `values: ['80', '92', '75', '88']` — strings, not numbers. The cause is in `read_scores`, which returns the lines unchanged. Change one thing: convert each line to an integer.

```python
def read_scores(path):
    with open(path) as reader:
        lines = reader.read().splitlines()
    return [int(line) for line in lines]
```

**Bug 2: misspelled name.** Rerun:

```text
Traceback (most recent call last):
  File "report.py", line 20, in <module>
    main()
  File "report.py", line 17, in main
    print("Average:", average(scores))
  File "report.py", line 11, in average
    return total / len(value)
NameError: name 'value' is not defined
```

The loop variable is `value`, but it does not exist after the loop ends; the parameter is `values`. Fix only that name:

```python
    return total / len(values)
```

**Bug 3: a silent wrong answer.** Rerun. There is no traceback now:

```text
Scores: [92, 75, 88]
Average: 85.0
```

The file has four scores, but only three were printed. A traceback cannot help because nothing raised an error. Use a print to compare intermediate state with expectation: the expected first score is `80`, and it is missing. The `[1:]` in `main` drops it. The slice may have been intended for a header row, but this file has none. Remove it:

```python
    scores = read_scores("scores.txt")
```

Rerun. Expected:

```text
Scores: [80, 92, 75, 88]
Average: 83.75
```

Each repair was one change followed by one rerun. That order matters: fixing all three at once would leave no way to know which change fixed which failure. Remove the debugging prints once the output is correct.
</details>

<details>
<summary>
Show me a repeatable debugging workflow: reproduce, read the error, form one hypothesis, change one thing and rerun.
Test it on a NameError and an off-by-one error.
</summary>

---

Debugging is a loop, not a burst of inspiration. Use the same five steps every time.

1. **Reproduce.** Find the smallest command and input that shows the problem. Write down the expected result and the actual result. If it happens only sometimes, the missing detail — input, order or timing — is part of the bug.
2. **Read the error.** For a traceback, read the last line and the deepest frame. If there is no error, compare printed values with expectations.
3. **Form one hypothesis.** State a single specific cause and a prediction: "The loop starts at 1, so index 0 is never visited; printing each index will show 1 and 2 but never 0." A hypothesis you cannot test with a print or a small change is too vague.
4. **Change one thing.** Make the smallest edit that tests the hypothesis, or add one print. Rerun exactly the same reproduction.
5. **Record the result.** If it worked, remove the probes and add a test. If it did not, revert the change and form the next hypothesis. Reverting matters: two simultaneous edits make the next result unreadable.

**A `NameError`.**

```python
def describe(count):
    if count == 1:
        return "1 item"
    return f"{count} items"


def main():
    items = ["pen", "cup"]
    print(describe(count))


main()
```

The traceback ends with `NameError: name 'count' is not defined` and points at line 9. The traceback says the name does not exist at the call, not inside the function. Hypothesis: the caller has `items`, but uses a name that was never assigned; it should pass the number of items. Prediction: `describe(len(items))` prints `2 items`. Make that one change and rerun. Expected: `2 items`.

**An off-by-one error.**

```python
def count_matches(words, target):
    matches = 0
    for index in range(1, len(words)):
        if words[index] == target:
            matches += 1
    return matches


print(count_matches(["a", "b", "a"], "a"))
```

Expected `2`, actual `1`. There is no traceback, so the error is in the logic. Hypothesis: the loop starts at index 1, so the first word is skipped. Prediction: printing `index, words[index]` inside the loop will show 1, 2 but never 0. Add that one print, rerun and confirm. Then change `range(1, len(words))` to `range(len(words))` and rerun; expected `2`. Remove the print.

If a fix produces a new error, that is progress: the first bug is gone and a later one is visible. Follow the same five steps again.
</details>

## Phase 4: Learning SQLite and database queries

**Objective:** Store and retrieve information using a simple local database.

### Section 29: Understanding SQL

<details>
<summary>
Introduce SQL.
Explain that it is a language used to communicate with relational databases.
Introduce SELECT, INSERT, UPDATE and DELETE.
</summary>

---

SQL stands for **Structured Query Language**. It is the language we use to talk to a **relational database**, which stores information in **tables**: grids with named columns and rows of values, rather like a spreadsheet that many programs can share.

Think of a large public library. The shelves, the catalogue cards and the checkout desk all follow one set of rules, so any librarian can find or update a record. SQL is that shared set of rules for data. We call a request written in SQL a **query**, even when it changes data rather than only reading it.

Four keywords cover most of what we need.

- **SELECT** reads rows: `SELECT name FROM users;` asks for the `name` column of every row in `users`.
- **INSERT** adds a row: `INSERT INTO users (name) VALUES ('Ada');`
- **UPDATE** changes existing rows: `UPDATE users SET email = 'ada@example.com' WHERE id = 1;`
- **DELETE** removes rows: `DELETE FROM users WHERE id = 2;`

The words are English-like on purpose. A query reads almost like a sentence: select these columns from this table where this condition is true.

Why does this matter? Our web application needs information to survive a restart. The browser cannot keep it, and Python's memory forgets when the program stops. A relational database stores it safely on disk, and SQL is how our program, the database and other tools all agree to read and change it.

Later we will write SQL by hand, then generate it from Python. For now, notice only the shape: a verb, a table and a condition.
</details>

<details>
<summary>
Write a few simple SQL statements using a hypothetical users table.
Explain each statement without executing it yet.
</summary>

---

Our table is called `users`. Imagine it already has these columns: `id`, an integer; `name`, text; `email`, text; and `created`, a date.

**1. Read every row and every column**

```sql
SELECT * FROM users;
```

`SELECT` is the verb. `*` is shorthand for "all columns". `FROM users` names the table. The result would be the whole grid.

**2. Read only names and emails**

```sql
SELECT name, email FROM users;
```

Listing columns instead of `*` returns just those two, in that order. This is easier to read and does not rely on column order.

**3. Read one row by its identifier**

```sql
SELECT * FROM users WHERE id = 1;
```

`WHERE` filters rows. Only rows for which `id = 1` is true are returned. Without `WHERE`, every row is.

**4. Add a row**

```sql
INSERT INTO users (name, email) VALUES ('Ada Lovelace', 'ada@example.com');
```

`INSERT INTO` names the table and the columns being supplied. `VALUES` gives one value per column, in the same order. We do not supply `id` or `created`; the database can generate those. Text values sit in single quotes; numbers do not.

**5. Change a value**

```sql
UPDATE users SET email = 'ada@newmail.com' WHERE id = 1;
```

`SET` names the column and its new value; `WHERE` chooses the row. Drop the `WHERE` and every user's email changes — the classic disaster.

**6. Remove a row**

```sql
DELETE FROM users WHERE id = 1;
```

`DELETE FROM` names the table; `WHERE` again limits it to one row. Running it without `WHERE` empties the table.

Notice that each statement begins with its verb and that the condition at the end is what makes a change safe. We will execute these soon.
</details>

<details>
<summary>
Give me small SQL reading exercises.
Ask me to identify what each query would do and explain the correct answer.
</summary>

---

Here is a tiny `users` table. Read it first; every exercise refers to it.

| id | name | email | created |
|---|---|---|---|
| 1 | Ada | ada@example.com | 2025-01-05 |
| 2 | Grace | grace@example.com | 2025-01-06 |
| 3 | Alan | alan@example.com | 2025-01-07 |

Cover the answer and say aloud what each query returns.

**Exercise 1:** `SELECT name FROM users;`
Answer: the three names, and nothing else. Common mistake: expecting whole rows; naming `name` limits the columns.

**Exercise 2:** `SELECT * FROM users WHERE id = 2;`
Answer: one row, Grace's. Common mistake: thinking this means "all users whose name starts with something"; only id 2 matches.

**Exercise 3:** `SELECT name FROM users WHERE email = 'ada@example.com';`
Answer: `Ada`. The condition is on `email`, but the selected column is `name`.

**Exercise 4:** `INSERT INTO users (name, email) VALUES ('Edsger', 'edsger@example.com');`
Answer: adds a fourth row. The statement returns nothing useful to look at; the change is the result. The database assigns a new `id`.

**Exercise 5:** `DELETE FROM users WHERE id = 3;`
Answer: removes Alan. Two rows remain. Common mistake: writing `DELETE * FROM` or forgetting `WHERE`.

**Exercise 6:** `UPDATE users SET email = 'grace@newmail.com';`
Answer: changes *every* row's email to that address, because there is no `WHERE`. This is the trap to spot.

You are ready when you can say for each query: which verb, which columns, which rows and whether the data changes.
</details>

### Section 30: Introduction to SQLite

<details>
<summary>
Introduce SQLite.
Explain that it is a relational database stored in a file.
Explain why we do not need to install and administer a separate database server.
</summary>

---

**SQLite** is a relational database that lives in a single ordinary file, often named something like `app.db`. There is no separate server process to install, start, configure or administer.

This is different from most databases you hear about, such as PostgreSQL or MySQL. Those run as long-lived servers: one central program holds the data, and applications connect to it over a network. They are excellent for large, shared, busy systems, but they bring installation, user accounts, ports, backups and maintenance.

SQLite takes another approach. The database engine is a small library linked into your program. When Python opens `app.db`, it reads and writes that file directly. The file contains the tables, the rows, the indexes and the schema — the definitions of tables and columns. Copy the file and you have a complete backup. Delete it and the database is gone, along with any typo.

An analogy: a database server is a bank with a counter; you go to it. SQLite is a ledger you carry in your bag. All the work happens in the book itself.

Why choose it? For our project it removes a whole category of setup problems. There is nothing to install beyond Python, which already includes the `sqlite3` module. There are no credentials to manage and no network connection that can fail. SQLite handles far more data and traffic than a learning project will produce, and it is genuinely used in production for phones, desktop apps and small websites.

The trade-off arrives much later: many processes writing at once, or several machines sharing one database. Until then, one file is exactly the simplicity we need.
</details>

<details>
<summary>
Create a SQLite database file for our application.
Use a simple Python example to open the database.
Explain what the database file represents.
</summary>

---

Create the `database` folder at the project root, then open the file from Python.

```bash
mkdir -p database
```

Create `open_database.py`:

```python
import sqlite3

DATABASE_PATH = "database/app.db"

connection = sqlite3.connect(DATABASE_PATH)
connection.execute("SELECT 1")
connection.close()

print("Opened", DATABASE_PATH)
```

`import sqlite3` loads the module that ships with Python; nothing needs installing. `DATABASE_PATH` is the file we are creating, relative to the project root. `sqlite3.connect` opens the file if it exists and creates it if it does not. `connection.execute("SELECT 1")` sends a tiny query that returns one value; it proves the connection is open and changes no data. `close` releases the file.

No table is created yet. The file is an empty database, prepared for the next section, where we define the `users` table.

The database file is not a program and not a document. It is a structured container: one file holding the schema (table definitions) and the rows. It is the application's durable memory. When the program stops, the file remains; when it starts again, the same data is there.

Run it from the project root:

```bash
python open_database.py
```

Expected output: `Opened database/app.db`. A new file appears in `database/`. It may be empty or only a few kilobytes; an empty database needs very little space until tables and rows are added.

We will move this opening code into `app/database.py` when we build the application module. For now, the important fact is that the database is a file we can find, inspect, copy and back up.
</details>

<details>
<summary>
Show me how to verify that the database file exists and that Python can open it.
Explain how to diagnose permission and file-path problems.
</summary>

---

Verify in two steps: does the file exist, and can Python open it?

**Step 1 — the file exists.**

```bash
ls -l database/app.db
```

Expected: one line beginning with `-rw-` showing the size and date. On Windows PowerShell, use `Get-Item database\app.db`.

**Step 2 — Python can open it.**

Create `check_database.py`:

```python
import sqlite3

path = "database/app.db"
connection = sqlite3.connect(path)
row = connection.execute("SELECT 1").fetchone()
tables = connection.execute(
    "SELECT name FROM sqlite_master WHERE type = 'table'"
).fetchall()
integrity = connection.execute("PRAGMA integrity_check").fetchone()
connection.close()

print("Connected:", row)
print("Tables:", [name for (name,) in tables])
print("Integrity:", integrity)
```

Run it from the project root:

```bash
python check_database.py
```

Expected at this stage: `Connected: (1,)`, `Tables: []` and `Integrity: ('ok',)`. `SELECT 1` proves the connection works. The second query reads SQLite's own catalogue, `sqlite_master`, which lists every table; an empty list is correct because no table has been created yet. After Section 31, the same command should print `['users']`. `PRAGMA integrity_check` asks SQLite to verify the file's internal structure; `ok` means it is a valid database.

If it fails:

- **`unable to open database file`** — the `database` folder does not exist, or you lack permission to write in it. Create it with `mkdir -p database` and check with `ls -ld database`.
- **`file is not a database`** — the file exists but is not a SQLite database. It may be a text file or a different format with the wrong name. Check with `file database/app.db` and recreate it with `open_database.py`.
- **`PermissionError`** — the file or folder belongs to another user. Fix ownership or move the project to a folder you own.
- **`Tables` lists something unexpected** — you may be connected to another database, or the file already contains objects from an earlier experiment. Print the absolute path to confirm which file you opened.
- **The file is missing after running the script** — the path was interpreted from a different working directory. Run both commands from the project root and compare the printed path.

Success: the file exists, `SELECT 1` returns `(1,)`, `integrity_check` returns `ok`, and the table list is empty or, after Section 31, contains `users`. The database is ready for the next step.
</details>

### Section 31: Database tables

<details>
<summary>
Explain database tables, columns, rows, primary keys and data types.
Introduce basic SQL table creation.
</summary>

---

A **table** is a named grid of related information. In a relational database, every table has **columns** — named fields, each holding one kind of value — and **rows**, each holding one record. If `users` has columns `id`, `name`, `email` and `created`, then one row holds one user's four values.

Think of a sheet of graph paper. The headings across the top are the columns; each horizontal line of squares is a row. The column definitions stay fixed during ordinary use; rows are added and removed.

A **primary key** is a column, or set of columns, whose value uniquely identifies each row. No two rows may share it, and it may not be empty. SQLite's common choice is an integer named `id` that increases automatically: `INTEGER PRIMARY KEY AUTOINCREMENT`. The key lets us say "the user with id 7" unambiguously. Names are not safe keys, because two people can share one; email addresses may change.

A **data type** describes what sort of value a column stores. SQLite supports several, but these matter now:

- `INTEGER` — whole numbers, such as `7`.
- `TEXT` — character strings, such as `'Ada'`.
- `REAL` — decimal numbers, such as `3.14`.
- `BLOB` — raw bytes, for files or images.
- `NULL` — the absence of a value.

SQLite is flexible about types, but declaring them documents intent and helps other tools. `NOT NULL` forbids empty values; `UNIQUE` forbids duplicates.

Basic table creation:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);
```

`CREATE TABLE` names the new table; the parentheses list columns, each with a name and a type, separated by commas. That one statement defines the shape every later query relies on.
</details>

<details>
<summary>
Create a users table in our SQLite database.
Include an integer ID, name, email address and creation date.
Explain every SQL statement.
</summary>

---

Create `create_users_table.py`:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")
connection.execute("""
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    created TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
)
""")
connection.commit()
connection.close()

print("users table ready")
```

Run it from the project root:

```bash
python create_users_table.py
```

The statement, clause by clause:

- `CREATE TABLE IF NOT EXISTS users` — create a table named `users`. The `IF NOT EXISTS` part makes the script safe to rerun: if the table already exists, SQLite does nothing instead of raising an error.
- `id INTEGER PRIMARY KEY AUTOINCREMENT` — `id` stores whole numbers, is the row's unique identifier, and is filled automatically. SQLite starts at 1 and normally never reuses a value, even after a delete.
- `name TEXT NOT NULL` — text is required; an insert without a name fails.
- `email TEXT NOT NULL UNIQUE` — text is required and may not duplicate another row's email. This is a database rule, enforced even if the application forgets to check.
- `created TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP` — the creation time is stored as text and filled with the current date and time when a row is inserted without an explicit value.
- The parentheses group the column definitions; commas separate them. The final definition has no trailing comma.

`connection.commit()` saves the new table definition to `database/app.db`. Until it runs, the change belongs to an open transaction.

A table definition is called a **schema**. Changing it later — adding a column, changing a constraint — is a separate operation, not something `IF NOT EXISTS` will do. If an older `users` table exists with different columns, this script leaves it alone, so inspect it before assuming the new shape applies.
</details>

<details>
<summary>
Show me how to inspect the database and verify that the users table exists with the correct columns.
</summary>

---

Create `inspect_users.py`:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")

print("Tables:")
for row in connection.execute(
    "SELECT name FROM sqlite_master WHERE type = 'table' ORDER BY name"
):
    print(" ", row[0])

print("Columns in users:")
for row in connection.execute("PRAGMA table_info(users)"):
    print(row)

connection.close()
```

Run it from the project root:

```bash
python inspect_users.py
```

Expected output, approximately:

```text
Tables:
  users
Columns in users:
(0, 'id', 'INTEGER', 0, None, 1)
(1, 'name', 'TEXT', 1, None, 0)
(2, 'email', 'TEXT', 1, None, 0)
(3, 'created', 'TEXT', 1, 'CURRENT_TIMESTAMP', 0)
```

The first query reads SQLite's catalogue table, `sqlite_master`, which records every table, index and view. Seeing `users` proves the table exists in this file.

`PRAGMA table_info(users)` returns one row per column. The fields are: position (`cid`), column name, declared type, whether empty values are forbidden (`notnull`; 1 means required), the default value, and whether the column is the primary key (1 means yes). From this output we can check that `id` is the primary key, `name` and `email` are `TEXT` and required, and `created` is `TEXT` with a timestamp default.

If you have the SQLite command-line tool, these are equivalent:

```bash
sqlite3 database/app.db ".tables"
sqlite3 database/app.db ".schema users"
```

Common problems:

- **`no such table: users`** — the table script was never run against this file, or the path points to another database. Compare with `ls -l database/app.db`.
- **No output but no error** — `PRAGMA table_info` returns nothing when the table does not exist; the missing table is the explanation.
- **Wrong columns or types** — an older table with the same name exists. `IF NOT EXISTS` preserved it. Decide whether to migrate it or, for practice data, delete the file and recreate it.
- **`unable to open database file`** — the `database` folder is missing; create it first.

Success: `users` is listed, and the four expected columns appear with the right types and constraints.
</details>

### Section 32: Adding records

<details>
<summary>
Explain how INSERT statements add records to a database.
Explain the difference between a column and the value inserted into it.
</summary>

---

An `INSERT` statement adds a new row to a table. Its shape is:

```sql
INSERT INTO users (name, email) VALUES ('Ada Lovelace', 'ada@example.com');
```

There are two lists, and they play different roles.

- **Columns** are the names of the slots in the table: `name` and `email`. They are part of the table's structure and are written without quotes.
- **Values** are the actual information for one new row: `'Ada Lovelace'` and `'ada@example.com'`. Text values are written in single quotes.

Think of a paper form. The pre-printed labels are the columns; your handwriting in the boxes is the values. The label `Email` is not your email address; it only says where the address goes.

The two lists must line up: the first value fills the first named column, the second value the second, and so on. Reversing `name` and `email` without reordering the values stores them in the wrong places. SQLite will not stop you, because both columns are text.

Columns you leave out receive their default: an automatic `id`, a `created` timestamp if defined that way, or `NULL` if the column allows it. A column marked `NOT NULL` with no default must be supplied, or the insert fails.

Notice that a value is data, not SQL. A name such as `O'Brien` contains an apostrophe; placing it inside quotes needs care, which is exactly the problem parameterized queries solve later.

That distinction — structure in the column list, data in the values list — is the core idea.
</details>

<details>
<summary>
Insert three example users into our SQLite users table.
Explain the SQL statement and how SQLite generates primary keys.
</summary>

---

Create `insert_users.py`:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")

connection.execute("""
INSERT INTO users (name, email)
VALUES ('Ada Lovelace', 'ada@example.com')
""")
connection.execute("""
INSERT INTO users (name, email)
VALUES ('Grace Hopper', 'grace@example.com')
""")
connection.execute("""
INSERT INTO users (name, email, created)
VALUES ('Alan Turing', 'alan@example.com', '2025-01-07 09:00:00')
""")

connection.commit()

for row in connection.execute("SELECT * FROM users"):
    print(row)

connection.close()
```

Each statement names the table and the columns being filled. `VALUES` supplies the data, in the same order. The first two inserts omit `id` and `created`.

**How SQLite generates primary keys.** Because `id` is declared `INTEGER PRIMARY KEY AUTOINCREMENT`, SQLite chooses the next value automatically. With an empty table, Ada receives `1`, Grace `2` and Alan `3`. You do not calculate or supply these; the database guarantees uniqueness. For the first two rows, `created` gets its `DEFAULT CURRENT_TIMESTAMP`, so it is filled with the current date and time. Alan's row supplies an explicit `created` value, overriding the default.

`connection.commit()` saves all three inserts as one transaction. Without it, the changes may be lost when the program ends.

Run it from the project root:

```bash
python insert_users.py
```

Expected: three tuples, each beginning with 1, 2 and 3, with the names and emails you wrote.

Two things to know:

- The `email` column is `UNIQUE`, so running the script twice raises `UNIQUE constraint failed: users.email`. That is the constraint working, not a bug. For practice, delete `database/app.db` and recreate it, or `DELETE FROM users` and rerun.
- If the output shows `None` for a `created` value, the column was created without the default; inspect the schema with `PRAGMA table_info(users)`.
</details>

<details>
<summary>
Retrieve the inserted records and verify that all three appear correctly.
</summary>

---

Create `check_users.py`:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")
connection.row_factory = sqlite3.Row

rows = connection.execute(
    "SELECT id, name, email, created FROM users ORDER BY id"
).fetchall()

print("Count:", len(rows))
for row in rows:
    print(row["id"], "|", row["name"], "|", row["email"], "|", row["created"])

connection.close()
```

`row_factory = sqlite3.Row` lets us use column names as well as positions. `ORDER BY id` makes the output predictable. Run it from the project root:

```bash
python check_users.py
```

Expected output:

```text
Count: 3
1 | Ada Lovelace | ada@example.com | 2025-...
2 | Grace Hopper | grace@example.com | 2025-...
3 | Alan Turing | alan@example.com | 2025-01-07 09:00:00
```

The exact timestamp depends on when you ran the insert; the three names and emails must match exactly.

Verification checklist:

- Count is 3, not 0 or 6.
- Ids are 1, 2 and 3, in order.
- Each name sits beside its own email. If they are swapped, the insert listed columns in a different order than the values.
- `created` is filled for every row.

Common problems:

- **Count: 0** — you inserted into a different database file. Both scripts must run from the project root and use the same path.
- **`no such table: users`** — the table script was not run in this file, or the path points elsewhere.
- **Six rows** — you ran the insert script twice. Remove the extras with `DELETE FROM users WHERE id > 3;` or reset the database.
- **`UNIQUE constraint failed: users.email`** — the same email was inserted twice; this is the constraint doing its job.

Success: the count is 3, every value matches what was inserted, and each generated id belongs to the row that received it.
</details>

### Section 33: Retrieving records

<details>
<summary>
Explain SQL SELECT statements.
Introduce WHERE, ORDER BY and LIMIT.
Use examples involving our users table.
</summary>

---

`SELECT` reads information. The simplest form names the columns and the table:

```sql
SELECT name, email FROM users;
```

Use `*` for every column. `SELECT` never changes data; it produces a **result set**.

**WHERE** filters rows. It contains a condition that is true or false for each row:

```sql
SELECT * FROM users WHERE email = 'ada@example.com';
```

Only rows where the condition holds are returned. Text values need single quotes. Comparison operators include `=`, `!=`, `<`, `>`, `<=` and `>=`; `AND` and `OR` combine conditions. `WHERE id = 3` selects one row; `WHERE name = 'Ada'` may select several if names repeat.

**ORDER BY** sorts the result:

```sql
SELECT * FROM users ORDER BY name;
```

The default is ascending — A to Z, smallest first. `DESC` reverses it: `ORDER BY created DESC` puts the newest first; `ASC` states the default explicitly.

**LIMIT** caps how many rows come back:

```sql
SELECT * FROM users ORDER BY created DESC LIMIT 5;
```

This returns the five most recent users. Without `ORDER BY`, "the first five" is arbitrary; always sort when the order matters.

The clauses have a fixed order: `SELECT columns FROM table WHERE condition ORDER BY column LIMIT number`. SQL reads roughly like English, but the order of the clauses is not optional.

Why it matters: a table may hold thousands of rows, and a page may need only one or a few. Filtering and limiting in SQL avoids loading everything into Python just to throw most of it away.
</details>

<details>
<summary>
Create queries that retrieve all users, retrieve one user by ID and retrieve users in alphabetical order.
</summary>

---

The three queries are:

```sql
-- 1. All users
SELECT id, name, email, created FROM users ORDER BY id;

-- 2. One user by ID
SELECT id, name, email, created FROM users WHERE id = 2;

-- 3. Users in alphabetical order
SELECT id, name, email, created FROM users ORDER BY name ASC;
```

The first lists every column rather than `*`, so the output order is fixed. `ORDER BY id` makes the result predictable.

The second uses `WHERE id = 2`. A primary-key lookup returns at most one row. If no row matches, the result is empty, not an error.

The third sorts by `name`; `ASC` is the default and can be omitted. Names are compared as text, so capitalization matters in SQLite's default ordering: uppercase letters sort before lowercase ones.

Run them from Python:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")
queries = {
    "all": "SELECT id, name, email FROM users ORDER BY id",
    "one": "SELECT id, name, email FROM users WHERE id = 2",
    "alphabetical": "SELECT id, name, email FROM users ORDER BY name ASC",
}
for label, sql in queries.items():
    print(label)
    for row in connection.execute(sql):
        print(" ", row)
connection.close()
```

`connection.execute` returns something we can loop over, one tuple per row. Expected for our data: all three rows; only Grace for `one`; Ada, Alan and Grace for `alphabetical`.

Keep the SQL itself in one place. Later we will move these strings into query functions and then build some of them with PyPika. Run each query on its own first, so a mistake in one does not hide inside another's output.
</details>

<details>
<summary>
Run each query and verify that the correct records are returned.
Explain how to identify incorrect filtering conditions.
</summary>

---

Run the three queries from the previous answer and compare against the known rows:

| id | name | email |
|---|---|---|
| 1 | Ada Lovelace | ada@example.com |
| 2 | Grace Hopper | grace@example.com |
| 3 | Alan Turing | alan@example.com |

**Test 1 — all users.** Expected three rows, ids 1, 2 and 3. If you see zero rows, the database is empty or you opened the wrong file. If you see more than three, earlier inserts were run twice.

**Test 2 — one user by ID.** `WHERE id = 2` must return exactly one row, Grace. If it returns nothing, there is no row with that id; check with `SELECT id FROM users`. If it returns three rows, the `WHERE` clause is missing or the condition is always true, for example `WHERE id = id`.

**Test 3 — alphabetical order.** Expected Ada, Alan, Grace. If the order is different, check whether `ORDER BY` names the right column; `ORDER BY id` gives insertion order, a common mix-up. If a `WHERE` remains from the previous query, it filters this one too.

How to identify a wrong filter:

1. Run `SELECT * FROM users;` to see all rows.
2. Run `SELECT * FROM users WHERE <condition>;` and compare.
3. Ask which rows should match and which should not. If a row that should not match appears, the condition is too loose: `OR` used instead of `AND`, the wrong column, or no condition. If a row that should match is missing, the condition is too tight: wrong spelling, case or value.
4. Test one condition at a time. Remove it; if the result becomes correct, the condition is the cause.
5. Remember that text comparisons are exact unless told otherwise: `'ada'` is not `'Ada'`.

Success: all three tests return exactly the rows above, in the stated order, with no extra or missing rows.
</details>

### Section 34: Updating and deleting records

<details>
<summary>
Explain SQL UPDATE and DELETE.
Explain why WHERE conditions are important and what can happen if they are omitted.
</summary>

---

`UPDATE` changes values in existing rows. `DELETE` removes rows. Both use the same filtering clause as `SELECT`, and both are dangerous without it.

Shape of `UPDATE`:

```sql
UPDATE users SET email = 'ada@newmail.com' WHERE id = 1;
```

`UPDATE users` names the table. `SET email = ...` gives the new value. `WHERE id = 1` chooses the row. You can set several columns with commas: `SET name = 'Ada L.', email = '...'`. The new value may also refer to the old one, as in `SET id = id + 1`, though changing primary keys is rarely wise.

Shape of `DELETE`:

```sql
DELETE FROM users WHERE id = 3;
```

`DELETE FROM users` names the table; `WHERE` chooses rows. There is no column list, because the whole row goes.

**Why WHERE matters.** These statements are declarations: they apply to every row that matches. If the condition matches no rows, nothing happens, silently. If it matches every row — or if you omit it — every row is changed or removed.

A missing `WHERE` is the most common destructive mistake in SQL:

- `UPDATE users SET email = 'x@example.com';` sets every user's email to the same value, destroying the originals.
- `DELETE FROM users;` empties the table.

There is no undo. SQLite will not warn you, and `commit` makes it permanent.

Safety habits:

- Write the `SELECT` first with the same `WHERE`; confirm it returns exactly the rows you intend.
- Then replace `SELECT *` with `UPDATE ...` or `DELETE`.
- Use the primary key, which selects at most one row.
- Run `SELECT` again after the change.
- Keep a backup of `database/app.db` before risky work.
</details>

<details>
<summary>
Update one user's email address and delete another user's record.
Use explicit WHERE conditions.
</summary>

---

Create `update_and_delete.py`:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")

connection.execute(
    "UPDATE users SET email = 'grace@navy.example.com' WHERE id = 2"
)
connection.execute(
    "DELETE FROM users WHERE id = 3"
)

connection.commit()

for row in connection.execute("SELECT id, name, email FROM users ORDER BY id"):
    print(row)

connection.close()
```

The first statement changes exactly one row: the user whose `id` is 2. `SET email = ...` names the column and the new value; the `WHERE` restricts the change to that row. Because `id` is the primary key, at most one row can match.

The second removes the row whose `id` is 3. Again, the primary key makes the target exact.

`connection.commit()` is essential. Until it runs, the changes belong to an open transaction and other connections may not see them; if the program ends without committing, SQLite may roll them back. The commit groups both changes as one unit.

Expected output after running:

```text
(1, 'Ada Lovelace', 'ada@example.com')
(2, 'Grace Hopper', 'grace@navy.example.com')
```

Alan's row is gone; Grace's email is new; Ada is untouched.

Before running, check the targets:

```sql
SELECT id, name FROM users WHERE id IN (2, 3);
```

You should see two rows, Grace and Alan. That step turns an assumption into evidence.

Run the script once. Running it again is harmless for the update, which sets the same value, and for the delete, which finds no row with `id = 3`; but repeating destructive scripts is a habit to avoid. If no row 2 appears in the output, or row 3 remains, use the checklist in the next answer.
</details>

<details>
<summary>
Retrieve the affected records and verify that the update and deletion occurred correctly.
Explain how to avoid accidental changes to every record.
</summary>

---

Verify with targeted queries, not just the happy path:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")
connection.row_factory = sqlite3.Row

print("All users:")
for row in connection.execute("SELECT * FROM users ORDER BY id"):
    print(dict(row))

print("Updated user:")
row = connection.execute("SELECT * FROM users WHERE id = 2").fetchone()
print(dict(row) if row else None)

print("Deleted user count:")
count = connection.execute(
    "SELECT COUNT(*) FROM users WHERE id = 3"
).fetchone()[0]
print(count)

connection.close()
```

Expected: two users in total; id 2 has `grace@navy.example.com`; the count for id 3 is `0`. `fetchone()` returns `None` when nothing matches, which is why we guard the conversion with `if row`.

If verification fails:

- **Still three users** — the delete did not run, or you did not commit. Re-run the script and read any error.
- **Email unchanged** — the `WHERE` matched nothing. Check the id with `SELECT id, name FROM users`.
- **Every email changed, or no users left** — the `WHERE` was missing or wrong. Restore `database/app.db` from a backup, or rebuild it with the table and insert scripts.
- **`None` for id 2** — Grace's row is gone; an overly broad `DELETE` removed it.

**Avoiding accidental changes to every record:**

1. Preview with `SELECT` using the identical `WHERE`.
2. Use the primary key for single-row changes.
3. Never run `UPDATE` or `DELETE` without `WHERE` on a real table.
4. Inspect before committing. sqlite3 starts a transaction automatically for changes; a `SELECT` before `commit()` shows the pending state, and `rollback()` cancels it.
5. Wrap statements in small functions that require an id.
6. Keep a copy of `database/app.db` before experiments.

Success is evidence, not confidence: the update is visible, the deletion is absent, and everything else is unchanged.
</details>

### Section 35: Python sqlite3

<details>
<summary>
Introduce Python's built-in sqlite3 library.
Explain that it allows Python programs to connect to SQLite and execute SQL.
Introduce connections, cursors and transactions.
</summary>

---

Python includes `sqlite3`, a module that lets a program talk to a SQLite database file. No installation is needed.

Three ideas matter.

**Connection.** `sqlite3.connect("database/app.db")` opens the file and returns a connection object. The connection represents the conversation between Python and the database. Open one, use it, close it. If the path does not exist, SQLite creates an empty database there — convenient at first, and a source of "wrong empty database" confusion later.

**Cursor.** A cursor is an object that sends statements and walks through results. In modern use you rarely create one explicitly: `connection.execute(sql)` creates and uses a cursor for you. When you need two independent result sets at once, or more control, you can write `cursor = connection.cursor()` and `cursor.execute(sql)`. The cursor remembers where you are while looping over rows.

**Transaction.** A transaction groups changes so they either all succeed or none do. SQLite starts one automatically before the first `INSERT`, `UPDATE` or `DELETE`. Nothing becomes durable until `connection.commit()`. If something fails, `connection.rollback()` cancels the pending changes. This prevents half-finished operations, such as removing an amount from one account and failing before adding it to another.

Put together:

```python
import sqlite3

connection = sqlite3.connect("database/app.db")
row = connection.execute("SELECT COUNT(*) FROM users").fetchone()
print(row)
connection.close()
```

`fetchone()` returns the first result row as a tuple, so `(3,)` means three users.

Two habits prevent most trouble: close connections when done, and commit changes explicitly. Python's `with` statement can commit or roll back automatically, but it does not close the connection; we will meet it when it helps.

Why it matters: this is the bridge between the language we are learning and the data we have been exploring with SQL. Everything later builds on this module.
</details>

<details>
<summary>
Create a Python file that connects to our database, retrieves users and displays them.
Explain every line.
</summary>

---

Create `app/database.py` to hold the database code, and `list_users.py` at the project root to display it.

```python
# app/database.py
import sqlite3

DATABASE_PATH = "database/app.db"


def connect():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def get_users():
    connection = connect()
    try:
        rows = connection.execute(
            "SELECT id, name, email, created FROM users ORDER BY id"
        ).fetchall()
    finally:
        connection.close()
    return rows
```

```python
# list_users.py
from app.database import get_users

for user in get_users():
    print(user["id"], "|", user["name"], "|", user["email"], "|", user["created"])
```

Every line of the first file:

- `import sqlite3` loads the standard-library database module.
- `DATABASE_PATH` stores the location once, so every function uses the same file.
- `def connect():` begins a small function that opens a connection.
- `sqlite3.connect(DATABASE_PATH)` opens `database/app.db`; if the file is missing, SQLite creates an empty one.
- `connection.row_factory = sqlite3.Row` changes each result row so columns can be read by name, as in `user["name"]`.
- `return connection` hands the open connection back to the caller.
- `def get_users():` defines the first database operation.
- `connection = connect()` obtains a connection.
- `try:` begins a block whose `finally` always runs, even if the query fails.
- `connection.execute(...)` sends the SELECT and returns a cursor; `.fetchall()` collects every result row into a list.
- `finally: connection.close()` releases the file no matter what happened.
- `return rows` gives the list to the caller.

In `list_users.py`, the `from app.database import get_users` line means: inside the `app` folder, open `database.py`, and bring in `get_users`. The loop prints one line per row. Run it from the project root so `app` is importable:

```bash
python list_users.py
```
</details>

<details>
<summary>
Run the Python program and compare its output with the records stored in SQLite.
Explain how to diagnose database connection errors.
</summary>

---

Run the program from the project root:

```bash
python list_users.py
```

Expected output:

```text
1 | Ada Lovelace | ada@example.com | 2025-...
2 | Grace Hopper | grace@example.com | 2025-...
3 | Alan Turing | alan@example.com | 2025-01-07 09:00:00
```

Compare it with the database directly:

```bash
python check_users.py
```

Both should show the same rows in the same order. If they differ, one program is reading a different file; compare their `DATABASE_PATH` values.

**Diagnosing connection errors:**

- **`sqlite3.OperationalError: no such table: users`** — Python opened a database file, but not ours. This often means the path was wrong and `sqlite3.connect` silently created an empty file. Print the absolute path:
  ```python
  import os
  print(os.path.abspath("database/app.db"))
  ```
  Confirm it points inside the project and that `check_users.py` sees the table there.
- **`sqlite3.OperationalError: unable to open database file`** — the `database` folder does not exist, the path is misspelled, or the process lacks write permission. Create the folder, check its permissions and run from the project root.
- **`PermissionError: [Errno 13]`** — the file or folder belongs to another user. Fix ownership or move the project.
- **`ModuleNotFoundError: No module named 'app'`** — you are not in the project root, or the folder is not named `app`. The import path is relative to where you run the command.
- **`ModuleNotFoundError: No module named 'app.database'`** — `app/database.py` is missing or misspelled. Check the exact filename.
- **`sqlite3.OperationalError: database is locked`** — another process holds a write lock. Close other scripts and stray Python processes; SQLite allows one writer at a time.
- **An empty list with no error** — the connection worked but the table contains no rows. Check with `SELECT COUNT(*) FROM users`.

Success: `list_users.py` prints the same three rows that `check_users.py` reports, and no error appears.
</details>

### Section 36: Safe database queries

<details>
<summary>
Explain SQL injection.
Show why directly combining user-supplied text with SQL statements can be dangerous.
Introduce parameterized queries.
</summary>

---

**SQL injection** happens when user-supplied text is treated as part of the SQL command. Our programs must accept input — names, emails, search words — and that input may contain SQL syntax, deliberately or by accident.

Suppose a lookup is built by concatenation:

```python
email = input("Email: ")
sql = "SELECT * FROM users WHERE email = '" + email + "'"
```

Entering `ada@example.com` produces a reasonable query. Entering:

```text
' OR '1' = '1
```

produces:

```sql
SELECT * FROM users WHERE email = '' OR '1' = '1'
```

The condition is now always true, so the query returns every user. With a login table and a matching trick, this can bypass authentication; with `DELETE` or `UPDATE` built the same way, an attacker can change or destroy data. This is called **SQL injection**: injecting SQL through an input field.

The cause is not SQLite and not SQL. It is mixing **code** and **data** into one string. The database cannot tell which characters came from the program and which came from the user.

**Parameterized queries** fix this by keeping them separate. Write a placeholder in the SQL, then supply the value separately:

```python
connection.execute(
    "SELECT * FROM users WHERE email = ?",
    (email,),
)
```

The `?` is a placeholder. The second argument is a tuple of values, even when there is one value; the trailing comma makes it a tuple. sqlite3 sends the SQL and the values to SQLite by different paths. SQLite parses the statement once, then binds each value into its placeholder as data. A quote inside the value is just a quote in a string; it can never become SQL.

Named placeholders work too:

```python
connection.execute(
    "SELECT * FROM users WHERE email = :email",
    {"email": email},
)
```

Use parameters for **every** value that comes from a person, a file, another program or a web request. Table and column names cannot be bound; only values can.
</details>

<details>
<summary>
Modify our database functions to use sqlite3 placeholders and bound parameters for all user-supplied values.
Explain the difference between SQL code and parameter values.
</summary>

---

Here is `app/database.py` with every user-supplied value bound:

```python
import sqlite3

DATABASE_PATH = "database/app.db"


def connect():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def get_users():
    connection = connect()
    try:
        return connection.execute(
            "SELECT id, name, email, created FROM users ORDER BY id"
        ).fetchall()
    finally:
        connection.close()


def get_user_by_email(email):
    connection = connect()
    try:
        return connection.execute(
            "SELECT id, name, email, created FROM users WHERE email = ?",
            (email,),
        ).fetchone()
    finally:
        connection.close()


def add_user(name, email):
    connection = connect()
    try:
        connection.execute(
            "INSERT INTO users (name, email) VALUES (?, ?)",
            (name, email),
        )
        connection.commit()
    finally:
        connection.close()
```

The **SQL code** is the fixed text: `SELECT ... WHERE email = ?` and `INSERT INTO users (name, email) VALUES (?, ?)`. It is a template chosen by us, never built from user text. The **parameter values** are the data: the `email`, `name` arguments supplied at run time.

The difference matters because SQLite treats them differently. The template is parsed; `?` marks a value slot. The values fill those slots without being parsed. A name such as `O'Brien` or `x'; DELETE FROM users; --` is stored and compared literally; it cannot alter the command.

Rules:

- One `?` per value, in the same order as the tuple.
- Always pass a tuple, even for one value: `(email,)`.
- Never use string formatting (`+`, `%`, f-strings) to place a value in SQL.
- Placeholders work for values, not table or column names. If those vary, choose from a fixed allowlist, not from raw input.

`commit` persists `add_user`; the reads need no commit. Test with `add_user("Ada O'Brien", "ada.obrien@example.com")` and confirm the row appears. The apostrophe is handled automatically.
</details>

<details>
<summary>
Test ordinary input, input containing apostrophes and unusual characters.
Verify that the input is treated as data rather than executable SQL.
</summary>

---

Create `test_parameters.py`:

```python
from app.database import add_user, get_user_by_email, get_users

samples = [
    ("Ada O'Brien", "ada.obrien@example.org"),
    ("D'Arcy", "darcy@example.org"),
    ("Grace", "grace+notes@example.org"),
    ('Quote "Test"', "quote@example.org"),
    ("Semi; Colon", "semi@example.org"),
    ("Robert'); DROP TABLE users; --", "bobby@example.org"),
]

for name, email in samples:
    add_user(name, email)

print("Total users:", len(get_users()))

for name, email in samples:
    row = get_user_by_email(email)
    print(repr(row["name"]) if row else "MISSING", "->", email)
```

Run it from the project root:

```bash
python test_parameters.py
```

Expected: the total increases by six, and every line prints the exact stored name, including `O'Brien`, `D'Arcy`, the double quote, the semicolon and the full injection-looking string. No line prints `MISSING`.

The last sample is the critical one. If SQL were built by concatenation, the text after the apostrophe could end the string and run `DROP TABLE users`. Because the value is bound as a parameter, it is stored as an ordinary name. Check directly:

```sql
SELECT id, name, email FROM users ORDER BY id DESC LIMIT 6;
```

Expected: those six rows with their text intact, and the `users` table still exists.

If you run the test a second time, the `UNIQUE` constraint rejects the duplicate emails. Remove the earlier test rows first:

```sql
DELETE FROM users WHERE email LIKE '%@example.org';
```

Common problems:

- **`sqlite3.ProgrammingError: Incorrect number of bindings supplied`** — the number of `?` placeholders does not match the values. Count them.
- **`TypeError: parameters are of unsupported type`** — a list or single string was passed where a tuple is needed; use `(value,)`.
- **The table is missing** — the code used string formatting somewhere. Inspect every SQL statement that touches user input.
- **Nothing appears** — you are working in a different database file; check `DATABASE_PATH`.

Success: unusual characters are stored verbatim, every sample is found again, and the table is intact. If all three hold, the input was treated as data, not SQL.
</details>

### Section 37: Introduction to PyPika

<details>
<summary>
Introduce PyPika as a Python SQL query builder.
Explain that it constructs SQL statements through Python expressions.
Explain the difference between writing SQL manually and building it with PyPika.
Explain what a query builder does and does not do.
</summary>

---

**PyPika** is a Python library for building SQL queries with Python objects instead of assembling SQL strings by hand.

Without PyPika, we write SQL as text:

```python
sql = "SELECT name, email FROM users WHERE id = 3"
```

This is fine while the query is fixed. As queries grow — optional filters, several sort orders, joins — string assembly becomes harder to read and easier to get wrong, especially spacing, commas and quoting.

With PyPika, we describe the query:

```python
from pypika import Query, Table

users = Table("users")
query = Query.from_(users).select(users.name, users.email).where(users.id == 3)
print(query.get_sql())
```

PyPika produces:

```sql
SELECT "name","email" FROM "users" WHERE "id"=3
```

The Python expression mirrors the SQL structure: `Query.from_` supplies the `FROM`, `select` supplies `SELECT`, and `where` holds a condition built with `==` rather than `=`. Table and column names are objects, which can be reused and checked by your editor.

What a query builder **does**: it assembles syntactically valid SQL from composable Python calls; it handles identifier quoting and clause order; it makes conditional building easier.

What it **does not do**: it does not run the query, does not connect to a database, and does not make user input safe automatically. It builds a string. That string still has to be executed, and any user-supplied values still need parameter binding. A value written directly into the Python expression becomes part of the SQL text; it is not a bound parameter.

Manual SQL is still the right tool for simple statements and for learning. PyPika helps when the query has moving parts. In every case, the reminder stands: user-supplied values are bound as parameters, not concatenated into the query.
</details>

<details>
<summary>
Install PyPika.
Create a small example that constructs a SELECT query for the users table.
Display the generated SQL.
Explain each part of the Python expression.
</summary>

---

Activate the virtual environment first, then install:

```bash
python -m pip install PyPika
```

The package is imported as `pypika`. Add it to `requirements.txt`:

```text
PyPika
```

Create `build_query.py`:

```python
from pypika import Query, Table

users = Table("users")

query = (
    Query.from_(users)
    .select(users.id, users.name, users.email, users.created)
    .orderby(users.name)
)

print(query.get_sql())
```

Run it from the project root:

```bash
python build_query.py
```

Expected output, approximately:

```sql
SELECT "id","name","email","created" FROM "users" ORDER BY "name"
```

Explanation of each part:

- `from pypika import Query, Table` brings in the two objects we need. `Query` starts a query; `Table` represents a table.
- `Table("users")` creates a table object named `users`. Referencing `users.name` gives a field object named `name` that belongs to that table; this is how PyPika knows which table a column comes from.
- `Query.from_(users)` starts a SELECT from that table. The trailing underscore avoids the Python keyword `from`.
- `.select(...)` lists the columns in output order. Calling `.select(users.name)` alone would return one column. There is also `select("*")` for all columns.
- `.orderby(users.name)` adds `ORDER BY name`. Ascending is the default.
- `query.get_sql()` returns the generated SQL as a string. It does not execute anything.

Because this query has no user-supplied values, the generated string is complete. When a query does contain a filter value, do not paste that value into the string. Use PyPika's `Parameter` support or execute an equivalent SQL statement with `?` placeholders, and bind the value separately. The builder and the binding are separate jobs.
</details>

<details>
<summary>
Run the example and verify that PyPika generates the expected SQL.
Compare the generated SQL with the equivalent statement written manually.
</summary>

---

**Run the example:**

```bash
python build_query.py
```

Expected output, approximately:

```sql
SELECT "id","name","email","created" FROM "users" ORDER BY "name"
```

PyPika wraps identifiers in double quotes. SQLite accepts double quotes around identifiers, so this output is valid SQLite. The exact spacing and quote style can change between PyPika versions; compare structure, not commas and spaces.

**The equivalent manual statement:**

```sql
SELECT id, name, email, created FROM users ORDER BY name;
```

They mean the same thing. PyPika's version quotes table and column names, which protects names that happen to match SQL keywords; ours did not need it.

**Compare clause by clause:**

| PyPika call | Generated SQL | Manual SQL |
|---|---|---|
| `Query.from_(users)` | `FROM "users"` | `FROM users` |
| `.select(users.id, ...)` | `SELECT "id","name",...` | `SELECT id, name, ...` |
| `.orderby(users.name)` | `ORDER BY "name"` | `ORDER BY name` |

**Verify that it actually runs**, not just prints. Save the generated text and pass it to sqlite3:

```python
import sqlite3
from pypika import Query, Table

users = Table("users")
sql = (
    Query.from_(users)
    .select(users.id, users.name)
    .orderby(users.name)
    .get_sql()
)

connection = sqlite3.connect("database/app.db")
for row in connection.execute(sql):
    print(row)
connection.close()
```

Expected: the same rows as `SELECT id, name FROM users ORDER BY name`, namely Ada, Alan and Grace.

If it fails:

- **`ModuleNotFoundError: No module named 'pypika'`** — the package is installed in a different environment. Activate `.venv` and reinstall.
- **`sqlite3.OperationalError: near "..."`** — the generated SQL is being passed incorrectly, or it contains a value where a placeholder belongs. Print `sql` exactly and run it in the SQLite shell.
- **`no such table: users`** — wrong database file or wrong working directory.

Success: the printed SQL matches the manual statement in meaning, and executing it returns the same rows. Remember that any user-supplied value in a real query must be bound as a parameter, not written into the generated string.
</details>

### Section 38: Combine PyPika and sqlite3

<details>
<summary>
Explain how PyPika and sqlite3 work together.
Explain that PyPika constructs SQL while sqlite3 executes it.
Explain parameter binding and why generated SQL must not be treated as automatically safe for arbitrary user input.
</summary>

---

The division of labour is simple:

- **PyPika constructs SQL.** It turns Python expressions into a SQL string.
- **sqlite3 executes SQL.** It connects to the file, sends the string, receives rows and manages transactions.

PyPika never touches the database. It has no connection and does not know whether a table exists. sqlite3 never helps build a query; it parses and runs the text it is given.

Think of a travel agent and an airline. The agent assembles the itinerary; the airline checks it and flies it. A printed itinerary is not a seat.

In code:

```python
import sqlite3
from pypika import Query, Table

users = Table("users")
sql = Query.from_(users).select(users.id, users.name).get_sql()

connection = sqlite3.connect("database/app.db")
rows = connection.execute(sql).fetchall()
connection.close()
```

`get_sql()` returns text; `connection.execute(sql)` runs it; `fetchall()` collects the rows.

**The safety caveat.** A query builder ensures that the SQL it builds is well-formed. It does not know which pieces came from a user. If you build a condition by embedding raw text:

```python
sql = f"SELECT * FROM users WHERE name = '{name}'"
```

PyPika is not involved, and the string can be injected. Even when PyPika builds the statement, its output is still SQL text; safety comes from **parameter binding**, where values are sent separately from the code.

PyPika can produce placeholders with its `Parameter` object:

```python
from pypika import Parameter

sql = (
    Query.from_(users)
    .select(users.id, users.name)
    .where(users.name == Parameter("?"))
    .get_sql()
)
# SELECT "id","name" FROM "users" WHERE "name"=?
```

The value is then supplied to `connection.execute(sql, (name,))`, not to PyPika. Never assume that "built by a library" means "safe for arbitrary input". The rule is: builder for structure, sqlite3 for execution, parameters for values.
</details>

<details>
<summary>
Create a small database module that uses PyPika to build suitable queries and sqlite3 to execute them.
Support retrieving users and adding records.
Use safe parameter binding for user-provided values. If a particular query-builder operation cannot produce a safely parameterized query, use a simple parameterized sqlite3 statement instead.
Do not introduce an ORM, model classes or repository framework.
</summary>

---

Here is `app/database.py`:

```python
import sqlite3

from pypika import Parameter, Query, Table

DATABASE_PATH = "database/app.db"
users = Table("users")


def connect():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def get_users():
    sql = (
        Query.from_(users)
        .select(users.id, users.name, users.email, users.created)
        .orderby(users.id)
        .get_sql()
    )
    connection = connect()
    try:
        return connection.execute(sql).fetchall()
    finally:
        connection.close()


def get_user_by_id(user_id):
    sql = (
        Query.from_(users)
        .select(users.id, users.name, users.email, users.created)
        .where(users.id == Parameter("?"))
        .get_sql()
    )
    connection = connect()
    try:
        return connection.execute(sql, (user_id,)).fetchone()
    finally:
        connection.close()


def add_user(name, email):
    connection = connect()
    try:
        connection.execute(
            "INSERT INTO users (name, email) VALUES (?, ?)",
            (name, email),
        )
        connection.commit()
    finally:
        connection.close()
```

How the pieces fit:

- `users = Table("users")` is created once and reused by every PyPika query.
- `get_users` builds a SELECT with no user-supplied values, so its generated SQL is complete and needs no parameters. sqlite3 executes it.
- `get_user_by_id` uses `Parameter("?")` in the `WHERE` clause. PyPika emits a `?` placeholder instead of writing the id into the SQL. `connection.execute(sql, (user_id,))` binds the value at execution time. This is the safe pattern for a value that could come from anywhere.
- `add_user` uses a plain parameterized sqlite3 statement. Insert values must be bound, and this fallback keeps the values entirely out of the SQL text. That satisfies the rule: when the builder would require embedding values, use sqlite3 placeholders instead.
- Both writes and reads own their connection and close it in `finally`.

This is a module of plain functions, not an ORM. There are no model classes, no repository layer and no automatic mapping between Python objects and tables. A function takes ordinary Python values, builds or executes SQL, and returns rows. That is enough for our project and keeps every step visible.
</details>

<details>
<summary>
Test retrieving and inserting records.
Verify that the generated SQL is correct and that user-supplied values are safely bound.
Explain the difference between query construction and execution.
</summary>

---

Create `test_database.py`:

```python
from pypika import Parameter, Query, Table

from app.database import add_user, get_user_by_id, get_users

print("Before:", len(get_users()))

add_user("Ada O'Brien", "ada.obrien@example.org")
add_user("Robert'); DROP TABLE users; --", "bobby@example.org")

rows = get_users()
print("After:", len(rows))
for row in rows:
    print(row["id"], "|", row["name"], "|", row["email"])

newest = rows[-1]
print("Fetched:", dict(get_user_by_id(newest["id"])))

users = Table("users")
sql = (
    Query.from_(users)
    .select(users.id, users.name)
    .where(users.name == Parameter("?"))
    .get_sql()
)
print("Generated:", sql)
print("Table still exists:", len(get_users()) > 0)
```

Run from the project root:

```bash
python test_database.py
```

Expected: the count rises by two; the printed names include the apostrophe and the injection-looking text exactly; `Fetched` shows the inserted row; `Generated` prints SQL containing `?` and no user value; the final line prints `True`. If you run it twice, delete the earlier test rows first:

```sql
DELETE FROM users WHERE email LIKE '%@example.org';
```

**Why the generated SQL is correct.** The SELECT names the four columns, the table and the ordering. The `WHERE` clause ends in `"name"=?`, not in a quoted name. The placeholder is part of the SQL code; the value travels separately.

**Why the values are safely bound.** `Parameter("?")` makes PyPika emit a placeholder. `connection.execute(sql, (value,))` supplies the value. sqlite3 gives the value to SQLite as data, so it cannot change the query's structure. The suspicious name is stored and printed as text, and the table survives.

**Construction versus execution.** Calling `get_sql()` only builds a string; no connection is opened, no table is read and no row is returned. Nothing is validated against the database. `connection.execute(sql, params)` is where SQLite parses the statement, plans it, binds the parameters and runs it. Printing correct SQL proves construction; only execution proves the query works.

Success: retrieve and insert both work, the generated SQL shows a placeholder rather than a value, and unusual input changes no part of the query.
</details>

### Section 39: A second table and relationships

<details>
<summary>
Explain one-to-many relationships and foreign keys using users and visits.
Explain why repeating user details in every visit is a problem and what a JOIN does.
</summary>

---

Our application has users, and we now want to record visits. One user can make many visits; each visit belongs to exactly one user. That is a **one-to-many relationship**.

A tempting first design is one table:

```text
visits(id, name, email, visited_at, note)
```

Every visit row repeats the user's name and email. That causes three problems:

- **Duplication.** A user with 500 visits has their details stored 500 times.
- **Update anomalies.** When an email changes, every row must be updated. If one is missed, the database disagrees with itself: which email is correct?
- **No safe deletion.** Deleting one visit is easy, but deleting a user means finding and deleting every visit, and nothing prevents a stray visit from pointing at a user who is gone.

The fix is to store each fact once. User details live in `users`; each visit stores only a **foreign key**, the id of the user it belongs to:

```text
users(id, name, email)
visits(id, user_id, visited_at, note)
```

A **foreign key** is a column that refers to the primary key of another table. In SQLite, declare it in the child table:

```sql
user_id INTEGER NOT NULL REFERENCES users(id)
```

With foreign-key enforcement on, SQLite rejects an insert whose `user_id` has no matching `users.id`, and rejects a delete of a user that still has visits, unless the relationship says what to do. This is **referential integrity**: no orphan rows. SQLite does not enforce foreign keys by default, so every connection must run:

```sql
PRAGMA foreign_keys = ON;
```

The pragma is per connection; setting it once in one script does not affect another.

A **JOIN** uses the key to combine the two tables for a query:

```sql
SELECT visits.visited_at, users.name
FROM visits
JOIN users ON users.id = visits.user_id;
```

Each visit is paired with its one user, using the stored id. The user's name is not copied into `visits`; it is looked up at query time. Change the name once in `users`, and every joined result shows the new value.

Think of the foreign key as an address, not a photocopy of the person's details. The details stay in one place; the address tells you where to find them.
</details>

<details>
<summary>
Create a visits table with a foreign key to users.
Insert visits, write a parameterized JOIN that lists each visit with its user's name, and build the same query with PyPika.
</summary>

---

Add the table and functions to `app/database.py`. First, create the table through the module:

```python
visits = Table("visits")


def create_visits_table():
    connection = connect()
    try:
        connection.execute(
            """
            CREATE TABLE IF NOT EXISTS visits (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                user_id INTEGER NOT NULL REFERENCES users(id),
                visited_at TEXT NOT NULL,
                note TEXT NOT NULL DEFAULT ''
            )
            """
        )
        connection.commit()
    finally:
        connection.close()
```

The `REFERENCES users(id)` clause is the foreign key. `NOT NULL` makes every visit belong to someone; a visit with no user would be meaningless.

Replace the existing `connect()` so every connection enables enforcement:

```python
def connect():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    connection.execute("PRAGMA foreign_keys = ON")
    return connection
```

Now add insertion and query functions:

```python
def add_visit(user_id, visited_at, note=""):
    connection = connect()
    try:
        connection.execute(
            "INSERT INTO visits (user_id, visited_at, note) VALUES (?, ?, ?)",
            (user_id, visited_at, note),
        )
        connection.commit()
    finally:
        connection.close()


def visits_with_user_names():
    sql = """
        SELECT visits.id, visits.visited_at, visits.note,
               users.name AS user_name
        FROM visits
        JOIN users ON users.id = visits.user_id
        ORDER BY visits.visited_at, visits.id
    """
    connection = connect()
    try:
        return connection.execute(sql).fetchall()
    finally:
        connection.close()


def visits_for_user(user_id):
    sql = """
        SELECT visits.id, visits.visited_at, visits.note,
               users.name AS user_name
        FROM visits
        JOIN users ON users.id = visits.user_id
        WHERE visits.user_id = ?
        ORDER BY visits.visited_at
    """
    connection = connect()
    try:
        return connection.execute(sql, (user_id,)).fetchall()
    finally:
        connection.close()


def visits_for_user_pypika(user_id):
    sql = (
        Query.from_(visits)
        .join(users)
        .on(users.id == visits.user_id)
        .select(
            visits.id,
            visits.visited_at,
            visits.note,
            users.name.as_("user_name"),
        )
        .where(visits.user_id == Parameter("?"))
        .orderby(visits.visited_at)
        .get_sql()
    )
    connection = connect()
    try:
        return connection.execute(sql, (user_id,)).fetchall()
    finally:
        connection.close()
```

The unfiltered JOIN contains no user-supplied values, so there is nothing to bind. The filtered query shows the safe pattern: `WHERE visits.user_id = ?` and `(user_id,)` are supplied separately, exactly as in the other database functions. The PyPika version builds the same statement with `Parameter("?")`, and sqlite3 still executes it and binds the value.

To try it, make `add_user` return the new id:

```python
def add_user(name, email):
    connection = connect()
    try:
        cursor = connection.execute(
            "INSERT INTO users (name, email) VALUES (?, ?)",
            (name, email),
        )
        connection.commit()
        return cursor.lastrowid
    finally:
        connection.close()
```

Then run a script against a scratch database:

```python
from app import database

database.create_visits_table()
ada = database.add_user("Ada Lovelace", "ada@example.com")
grace = database.add_user("Grace Hopper", "grace@example.com")
database.add_visit(ada, "2026-11-02", "Signed up")
database.add_visit(ada, "2026-11-09", "Completed profile")
database.add_visit(grace, "2026-11-10", "Signed up")

for row in database.visits_with_user_names():
    print(row["visited_at"], row["user_name"], "-", row["note"])

print("Ada, sqlite3:")
for row in database.visits_for_user(ada):
    print(row["visited_at"], row["note"])

print("Ada, PyPika:")
for row in database.visits_for_user_pypika(ada):
    print(row["visited_at"], row["note"])
```

Expected:

```text
2026-11-02 Ada Lovelace - Signed up
2026-11-09 Ada Lovelace - Completed profile
2026-11-10 Grace Hopper - Signed up
Ada, sqlite3:
2026-11-02 Signed up
2026-11-09 Completed profile
Ada, PyPika:
2026-11-02 Signed up
2026-11-09 Completed profile
```

`users.name AS user_name` gives the joined column a name that cannot be confused with a column on `visits`. The two filtered results must match row for row; that is the check that the builder and the handwritten SQL agree.
</details>

<details>
<summary>
Show how to verify the relationship: reject a visit for a missing user, handle deleting a user with visits, and check the joined results.
</summary>

---

Run these checks against a scratch database. Before each one, note the row counts:

```sql
SELECT COUNT(*) FROM users;
SELECT COUNT(*) FROM visits;
```

**1. Confirm enforcement is on.** On the same connection that performs the writes:

```python
connection = connect()
print(connection.execute("PRAGMA foreign_keys").fetchone()[0])
```

Expected `1`. If it prints `0`, foreign keys are off and every check below is meaningless. `PRAGMA foreign_keys = ON` must run on every connection; `connect()` does that.

**2. Reject a visit for a missing user.**

```python
try:
    add_visit(99999, "2026-12-01", "Orphan")
except sqlite3.IntegrityError as error:
    print("Rejected:", error)
```

Expected: `Rejected: FOREIGN KEY constraint failed`, and the visits count is unchanged. If the insert succeeds, the pragma is off, the `REFERENCES` clause is missing, or you are querying a different database file.

**3. Delete a user who has visits.** With the declared foreign key and no `ON DELETE` action, SQLite's default is `NO ACTION`, so the delete is refused:

```python
connection = connect()
try:
    connection.execute("DELETE FROM users WHERE id = ?", (ada,))
    connection.commit()
except sqlite3.IntegrityError as error:
    print("Refused:", error)
finally:
    connection.close()
```

Expected: `Refused: FOREIGN KEY constraint failed`; both counts are unchanged. This protects history. Decide the policy deliberately. Two common choices:

- **Refuse (recommended here).** The application checks and explains that a user with visits cannot be deleted until the visits are removed or reassigned. Deleting the visits first, then the user, is an explicit operator action.
- **Cascade.** Declare `REFERENCES users(id) ON DELETE CASCADE`. Deleting the user then deletes every visit automatically. It is convenient and dangerous: one delete silently erases history. SQLite cannot add this behaviour to an existing table; you must create a new table, copy the rows, drop the old one and rename.

To delete a user and their visits explicitly, use one transaction:

```python
def delete_user_and_visits(user_id):
    connection = connect()
    try:
        connection.execute(
            "DELETE FROM visits WHERE user_id = ?", (user_id,)
        )
        connection.execute("DELETE FROM users WHERE id = ?", (user_id,))
        connection.commit()
    finally:
        connection.close()
```

Both deletes commit together. If the second fails, closing without a commit rolls back the first, so no half-deleted user remains.

**4. Check the joined results.** After inserting three visits for two users, `visits_with_user_names()` must return one row per visit, each with a non-empty `user_name`, and the count must equal `SELECT COUNT(*) FROM visits`. `visits_for_user(ada)` must return only Ada's two visits. Run both the sqlite3 and PyPika versions; expected: identical rows in the same order. If they differ, print `sql` and compare the WHERE clauses.

**5. Check for orphans anyway.**

```sql
SELECT visits.id, visits.user_id
FROM visits
LEFT JOIN users ON users.id = visits.user_id
WHERE users.id IS NULL;
```

Expected: no rows. With enforcement on this is a belt-and-braces check; if it returns rows, enforcement was off at some point.

**Common failures:**

- **A duplicate row for one visit** means the join condition is missing or wrong, producing a cartesian product.
- **`user_name` is `None`** means an orphan and a `LEFT JOIN`; use an inner `JOIN` and repair the data.
- **Deleting a visit works but deleting the user fails** is the intended protective behaviour, not a bug.
- **The joined count is lower than the visits count** means some visits point at missing users and the inner join hides them; the orphan query finds them.

Success: missing users are rejected, a user with visits is protected until the visits are handled explicitly, and the joined query returns exactly one correctly named row per visit.
</details>

## Phase 5: Learning FastAPI

**Objective:** Turn our Python program into a working web application.

### Section 40: What is FastAPI?

<details>
<summary>
Introduce FastAPI as our Python web framework.
Explain what a framework does and how FastAPI receives browser requests and returns responses.
Explain why we are choosing it.
</summary>

---

**FastAPI** is a Python **web framework**: a library that provides the common machinery of a web application so we can concentrate on our own rules.

A framework does for a web application what a building's frame does for a house: it provides the structure — walls, floors and connections — and we fill in the rooms. Specifically, FastAPI listens for browser requests, decides which of our Python functions should handle each one, converts the request into usable Python values, and turns what our function returns into an HTTP response. It also reports errors consistently and produces automatic documentation.

The flow is:

1. The browser sends a request, for example `GET /users`.
2. The web server passes it to FastAPI.
3. FastAPI matches the method and URL to a **route** we defined.
4. It calls our Python function, perhaps supplying form fields or path values as arguments.
5. Our function returns content, often HTML.
6. FastAPI builds the response and the server sends it back.

Without a framework we would parse raw HTTP ourselves, decide which function to call, and format every response by hand — repetitive and easy to get wrong.

Why FastAPI?

- It is modern, well documented and widely used.
- It uses ordinary Python functions and **type hints**, so it is readable for beginners.
- It validates incoming data with Pydantic and reports mistakes clearly.
- It generates interactive API documentation automatically.
- It works naturally with the rest of our stack.

Alternatives include Flask and Django. Flask is simpler but leaves more work to us; Django is larger and opinionated. FastAPI fits this project: small, explicit routes, strong validation, and a clear path from our existing Python and SQLite code to a working site. We do not need everything it offers at once; we start with one route.
</details>

<details>
<summary>
Create a simple FastAPI application that returns a welcome message.
Explain the structure of the application.
</summary>

---

Our application will live in `app/main.py`. Create it with:

```python
from fastapi import FastAPI

app = FastAPI(title="Webonomicon Users")


@app.get("/")
def home():
    return {"message": "Welcome to our application"}
```

Line by line:

- `from fastapi import FastAPI` imports the framework's main class. This line will fail until FastAPI is installed; the next section covers installation.
- `app = FastAPI(...)` creates the application object. It is the central object the web server runs and FastAPI routes requests through. `title` is optional metadata used in the automatic documentation.
- `@app.get("/")` is a **decorator**: it registers the function below as the handler for HTTP GET requests to the path `/`. The `/` path is the site's root — the homepage.
- `def home():` is an ordinary Python function. FastAPI calls it when a matching request arrives.
- `return {"message": ...}` returns a Python dictionary. FastAPI converts it to **JSON** (JavaScript Object Notation), a text format for structured data. A browser will display that JSON; later we will return HTML instead.

Structure to notice: one file holds the application object and its routes. That is enough for a first program. As the project grows we will split routes into modules, but the pattern — decorator plus function — stays the same.

Do not run it yet: the next section installs FastAPI, and the section after that installs and starts Uvicorn, the server that delivers this application over HTTP.
</details>

<details>
<summary>
Show me how to verify that the application can respond to a browser request.
Explain the expected response.
</summary>

---

You can make a browser request only once the application is installed and a server is running it. Sections 41 and 42 do those jobs; this is the check to run when they are done.

**Steps:**

1. In a terminal, from the project root, activate the virtual environment.
2. Start the server: `uvicorn app.main:app --reload` (explained in Section 42).
3. Wait for a line like `Uvicorn running on http://127.0.0.1:8000`.
4. Open a browser at `http://127.0.0.1:8000/`.
5. Also open `http://127.0.0.1:8000/docs` for FastAPI's generated documentation.

**Expected response at `/`:**

```json
{"message": "Welcome to our application"}
```

The browser may show it as plain text with the braces and quotes. That is correct: FastAPI returned a dictionary and converted it to JSON. The status is 200.

**Verify the request in developer tools:** open DevTools, go to the Network tab and reload. The first entry is `/` with method GET and status 200; the Response tab contains the JSON.

**Common failures:**

- **`ModuleNotFoundError: No module named 'fastapi'`** — FastAPI is not installed in the active environment; see Section 41.
- **`ModuleNotFoundError: No module named 'app'`** — run from the project root; `app/main.py` must exist.
- **`Address already in use`** — port 8000 is occupied; Section 42 shows how to choose another.
- **`404 Not Found`** — the route path differs, or you requested a URL with an extra path segment.
- **Connection refused** — the server is not running, or it crashed; read the terminal.

Success: the browser shows the welcome JSON, the status is 200, and `/docs` lists the route.
</details>

### Section 41: Installing FastAPI

<details>
<summary>
Explain how FastAPI is installed as a Python package.
Explain how it relates to our virtual environment.
</summary>

---

FastAPI is distributed as a Python **package** — a bundle of code that can be installed into an environment and imported with `from fastapi import FastAPI`. It is not part of the Python standard library, so it must be installed.

The installation tool is `pip`, Python's package installer. A package often depends on other packages; pip installs those too. FastAPI depends on Starlette for web plumbing and Pydantic for data validation, among others.

The **virtual environment** is what makes this manageable. Recall that `.venv` is a private toolbox inside the project. When it is active, `python` and `pip` refer to that environment, not the system-wide one. Installing FastAPI while `.venv` is active puts it in `.venv`, visible only to this project. Two projects can then use different FastAPI versions without interfering, and removing the environment removes everything cleanly.

Install with:

```bash
python -m pip install "fastapi[standard]"
```

`python -m pip` means "run the pip module belonging to this Python", which is more reliable than calling `pip` alone, because the pip on your PATH might belong to a different interpreter. `"fastapi[standard]"` installs FastAPI plus its standard extras, including Uvicorn (the server) and the command-line helper. The square brackets are part of the package name; the quotes stop the shell from interpreting them.

Record the dependency in `requirements.txt`:

```text
fastapi[standard]
```

That file lets you or a server recreate the environment with `python -m pip install -r requirements.txt`.

Check after installing:

```bash
python -c "import fastapi; print(fastapi.__version__)"
```

Why it matters: an import that works in one terminal and fails in another usually means the virtual environment was not active. The package belongs to an environment, not to a file.
</details>

<details>
<summary>
Install FastAPI in our virtual environment.
Create the smallest possible application with one route.
Explain every line.
</summary>

---

From the project root, activate the virtual environment:

```bash
# macOS or Linux
source .venv/bin/activate
```

```powershell
# Windows PowerShell
.venv\Scripts\Activate.ps1
```

Your prompt should show the environment name. Then install and check:

```bash
python -m pip install "fastapi[standard]"
python -c "import fastapi; print(fastapi.__version__)"
```

The second command prints a version such as `0.115.0`. Add `fastapi[standard]` to `requirements.txt`.

Create the folder and the file `app/main.py`:

```python
from fastapi import FastAPI

app = FastAPI()


@app.get("/")
def read_root():
    return {"message": "Hello, world"}
```

Every line:

- `from fastapi import FastAPI` loads the framework and brings in the `FastAPI` class. If this raises `ModuleNotFoundError`, the environment is wrong or the install failed.
- `app = FastAPI()` creates the application object. FastAPI uses it to collect routes and to process every request. The name `app` matters later, because `uvicorn app.main:app` means "the object named `app` inside `app/main.py`".
- `@app.get("/")` is a decorator that registers the next function for GET requests to `/`. The method and path together identify a route.
- `def read_root():` is a plain function with no arguments. FastAPI calls it on a matching request; a function with parameters can receive input, as we will see.
- `return {"message": "Hello, world"}` returns a dictionary, which FastAPI serializes to JSON. The response status is 200 unless we say otherwise.

Nothing runs yet: importing this file creates the application object, but only a server can answer HTTP requests.

Success: the import command prints a version, and `app/main.py` exists exactly. The next section starts the server.
</details>

<details>
<summary>
Verify that FastAPI is installed and that the application imports successfully.
Explain common installation errors.
</summary>

---

**Check that FastAPI is installed:**

```bash
python -c "import fastapi; print(fastapi.__version__)"
```

Expected: a version number, for example `0.115.0`. If it prints, the package is importable by this Python.

**Check that the application imports:**

```bash
python -c "from app.main import app; print(repr(app.title), len(app.routes))"
```

Expected: the title you gave the app (or `''` if you used `FastAPI()` with no title) and a route count of at least four. FastAPI adds built-in routes for documentation and error handling, so the number is larger than the routes you wrote. The important part: no traceback. Importing `app.main` executes `FastAPI()` and registers the route; it does not start a server.

**Common installation errors:**

- **`ModuleNotFoundError: No module named 'fastapi'`** — installed in a different environment. Check `which python` (macOS/Linux) or `Get-Command python` (Windows), activate `.venv`, and reinstall. It may also mean the install ran before activation.
- **`ModuleNotFoundError: No module named 'app'`** — you are not in the project root, or `app/main.py` is missing. `python -c` runs from the current directory.
- **`pip: command not found`** — use `python -m pip`, which does not rely on a separate `pip` program.
- **`error: externally-managed-environment`** — you are trying to install into the system Python. Activate the virtual environment first.
- **SSL or network errors during install** — the package index cannot be reached; check the network, proxy or certificate settings, then retry.
- **`No matching distribution found for fastapi[standard]`** — the Python version may be too old. FastAPI requires Python 3.8 or newer; 3.10 or newer is a good target.
- **Version conflicts with another package** — read the message; it usually names the incompatible requirement. Install into a fresh `.venv` rather than fighting the old one.

If both check commands run without a traceback, FastAPI and the application are ready. The next step is running them.
</details>

### Section 42: Running the server

<details>
<summary>
Introduce Uvicorn.
Explain that it runs our FastAPI application as a web server.
Explain the difference between our Python application and the program that serves it over HTTP.
</summary>

---

**Uvicorn** is an **ASGI server**. It is the program that listens on a network port, accepts HTTP requests, translates each into the form FastAPI expects, and sends FastAPI's responses back over HTTP.

The distinction is easy to blur, so keep it sharp:

- Our **FastAPI application** is Python code: an object with routes and functions. It cannot listen on a port by itself. Running `python app/main.py` does not start a server.
- **Uvicorn** is a separate program that loads our application object and serves it. It owns the socket, the port and the HTTP conversation.

Think of a restaurant. The application is the kitchen: it knows the recipes and prepares dishes. Uvicorn is the dining room and the waiters: it takes orders from customers, carries them to the kitchen and carries plates back. A kitchen without a dining room cannot serve strangers; a dining room without a kitchen has nothing to serve.

This separation is useful. The same application can run under Uvicorn on a laptop, under a production server elsewhere, or inside a test client with no network at all. The application does not need to know.

The naming: ASGI stands for Asynchronous Server Gateway Interface, a standard that lets servers and Python web applications work together. Uvicorn is one implementation. It is fast, small and the usual companion for FastAPI. The `fastapi[standard]` install includes it; otherwise install `uvicorn[standard]`.

When you see `uvicorn app.main:app`, the part before the colon is the module path (`app/main.py`), and the part after is the object inside it named `app`. That is the whole handshake: Uvicorn imports the object and starts serving it.
</details>

<details>
<summary>
Install Uvicorn and run our application locally.
Explain the command used to start the server.
</summary>

---

If you installed `fastapi[standard]`, Uvicorn is already present. Check:

```bash
python -m uvicorn --version
```

Expected: something like `Running uvicorn 0.32.0 with CPython 3.12...`. If you installed plain `fastapi`, add Uvicorn:

```bash
python -m pip install "uvicorn[standard]"
```

Start the application from the project root:

```bash
uvicorn app.main:app --reload
```

Or, if the `uvicorn` command is not on your PATH:

```bash
python -m uvicorn app.main:app --reload
```

Every part of the command matters:

- `uvicorn` is the server program.
- `app.main` is the Python module: the `app` folder, then `main.py`. The dot replaces the folder slash, exactly as in an import statement.
- `:app` names the FastAPI object inside that module. It is the variable we created with `app = FastAPI()`.
- `--reload` tells Uvicorn to watch the project files and restart automatically when one changes. It saves you from stopping and starting the server after every edit. Use it during development, not in production.

Expected terminal output:

```text
INFO:     Will watch for changes in these directories: ...
INFO:     Uvicorn running on http://127.0.0.1:8000 (Press CTRL+C to quit)
INFO:     Started reloader process ...
INFO:     Started server process ...
INFO:     Application startup complete.
```

The server keeps running in that terminal; the prompt does not return. Stop it with Ctrl+C.

Common immediate errors:

- **`Could not import module "app.main"`** — wrong working directory or missing file.
- **`Attribute "app" not found in module "app.main"`** — the object is named something else, or the route code did not load.
- **`[Errno 48] Address already in use`** — see the next answer.

Success: the terminal prints the Uvicorn URL and does not exit.
</details>

<details>
<summary>
Open the application in a browser.
Explain how to recognize successful startup and how to diagnose port conflicts.
</summary>

---

**Open the application.** With the server running, visit:

```text
http://127.0.0.1:8000/
```

Expected: the browser displays `{"message": "Welcome to our application"}` (or your equivalent). In the terminal, a new pair of lines appears:

```text
INFO:     127.0.0.1:54321 - "GET / HTTP/1.1" 200 OK
```

That is the proof of success: Uvicorn accepted a connection and FastAPI returned status 200. Each browser reload adds another pair.

`127.0.0.1` means "this computer"; it is also called `localhost`. Port `8000` is the numbered door Uvicorn listens on. The browser's port `54321` is temporary and changes each time.

**Diagnose a port conflict.** If startup fails with:

```text
ERROR:    [Errno 48] error while attempting to bind on address ('127.0.0.1', 8000): address already in use
```

another program — often an earlier Uvicorn that was not stopped — owns port 8000. Find it:

```bash
# macOS or Linux
lsof -i :8000
```

```powershell
# Windows PowerShell
Get-NetTCPConnection -LocalPort 8000
```

Stop the old process with Ctrl+C in its terminal, or `kill <PID>`, or simply use another port:

```bash
uvicorn app.main:app --reload --port 8001
```

Then open `http://127.0.0.1:8001/`.

**Other diagnoses:**

- **Browser says "connection refused"** — no server is listening on that port; check the terminal and the port number.
- **Browser shows `404 Not Found`** — the server is running but the path does not match a route. Check the decorator path.
- **Terminal shows a traceback and the server stops** — an import or startup error; read the last line first.
- **The page never updates after an edit** — `--reload` may not have restarted because of a syntax error; check the terminal.

Success: the browser shows the welcome message, and the terminal logs a 200 for `GET /`.
</details>

### Section 43: Application routes

<details>
<summary>
Explain what a route is in a web application.
Explain how URLs connect to Python functions.
</summary>

---

A **route** is a rule that connects an HTTP **method** and **path** to a Python function. When a request arrives, FastAPI compares its method and path against the registered routes and calls the matching function.

The decorator creates the route:

```python
@app.get("/about")
def about():
    return {"page": "about"}
```

`@app.get` means "register the function that follows for GET requests". `"/about"` is the path. The function name is not part of the URL; it is just a Python name. We could call it `def anything():` and the route would still be `/about`.

The flow:

1. The browser asks for `GET /about`.
2. Uvicorn passes the request to FastAPI.
3. FastAPI searches its route table for a GET route with path `/about`.
4. It finds `about` and calls it with no arguments.
5. The function returns a value; FastAPI converts it to a response.
6. The browser receives it.

Paths can contain **path parameters**:

```python
@app.get("/users/{user_id}")
def get_user(user_id: int):
    return {"user_id": user_id}
```

Here `{user_id}` is a placeholder. A request to `/users/7` matches, and FastAPI passes `7` to the function. The type hint `int` makes FastAPI convert the text to a number and reject a non-number with a clear error. This is the link between a URL and the function's arguments.

A **404 Not Found** means no route matched. A **405 Method Not Allowed** means the path exists but not for that method — for example, a GET request to a path defined only with `@app.post`.

Why routes matter: every page and action in our application will be one. The homepage, the user list and the form submissions are all paths plus functions. Keeping each small and single-purpose makes the application understandable.
</details>

<details>
<summary>
Create homepage, about and contact routes in FastAPI.
Return a simple response from each route.
</summary>

---

Add the three route functions to your existing `app/main.py`, keeping its imports and `app` object. The complete file for this step is:

```python
from fastapi import FastAPI
from fastapi.responses import HTMLResponse

app = FastAPI(title="Webonomicon Users")


@app.get("/")
def home():
    return HTMLResponse(
        "<h1>Home</h1>"
        "<p>Welcome to our user application.</p>"
        "<p><a href='/about'>About</a> | <a href='/contact'>Contact</a></p>"
    )


@app.get("/about")
def about():
    return HTMLResponse(
        "<h1>About</h1>"
        "<p>This application stores and displays users.</p>"
        "<p><a href='/'>Home</a></p>"
    )


@app.get("/contact")
def contact():
    return HTMLResponse(
        "<h1>Contact</h1>"
        "<p>Email the team at team@example.com.</p>"
        "<p><a href='/'>Home</a></p>"
    )
```

What each part does:

- Each `@app.get(path)` registers a route for GET requests at that path.
- Each function returns a string of HTML wrapped in `HTMLResponse`. Without `HTMLResponse`, FastAPI would treat the string as data and return JSON, and the browser would show the tags rather than render them.
- The `<a href=...>` links are ordinary HTML links. Clicking `/about` sends `GET /about`.
- The functions are separate and small; each owns one URL. That is the pattern every later route will follow.

With `--reload` running, Uvicorn restarts when you save the file. Visit `/`, `/about` and `/contact` to see each page. The home page's links should take you to the other two.

Each route is independent: a mistake in one does not stop the others from working, and you can test and fix them one at a time. The HTML strings are ordinary Python strings, so adjacent quoted pieces are joined into one response.

Keep the HTML minimal for now. We are proving that URLs reach functions and functions reach the browser; appearance and shared layouts come later.
</details>

<details>
<summary>
Visit each URL and verify that it displays the correct response.
Test an unknown URL and explain the result.
</summary>

---

With the server running, visit each URL:

| URL | Expected content | Status |
|---|---|---|
| `http://127.0.0.1:8000/` | heading "Home" and two links | 200 |
| `http://127.0.0.1:8000/about` | heading "About" | 200 |
| `http://127.0.0.1:8000/contact` | heading "Contact" and an email address | 200 |

The browser should *render* the headings, not show `<h1>` as text. If you see the tags literally, the response is plain text rather than HTML; check that you returned `HTMLResponse`, not a bare string or a dictionary.

Click the links on the home page. Each click triggers a new request; the terminal logs a 200 for the new path. That proves the URL-to-function connection: the browser asked, FastAPI matched, and the function ran.

**Test an unknown URL:** visit `http://127.0.0.1:8000/nothing`.

Expected status: **404 Not Found**, with a JSON body:

```json
{"detail": "Not Found"}
```

No route matches the method GET and path `/nothing`, so FastAPI returns its standard not-found response. This is not a crash; it is a correct answer saying the address does not exist.

**Test a wrong method:** if a path is defined only for POST, a GET to it returns **405 Method Not Allowed**. The path exists; the method does not.

**Diagnose common problems:**

- **All URLs 404** — the routes were added to a different file than the one Uvicorn runs, or the server did not reload after the edit.
- **`/about` returns the home page** — the two routes probably share the same path, or the browser cached the page; force a reload.
- **`Internal Server Error` (500)** — a Python exception in the function; read the terminal traceback.
- **`AttributeError` for `HTMLResponse`** — import it with `from fastapi.responses import HTMLResponse`.
- **Browser cannot connect** — the server is not running.

Success: three 200 responses with rendered HTML, one deliberate 404 with `Not Found`, and one request logged per visit.
</details>

### Section 44: HTTP methods

<details>
<summary>
Explain HTTP GET and POST.
Explain why retrieving information and submitting information are different operations.
</summary>

---

HTTP defines **methods** — the verb of a request. The two we need now are **GET** and **POST**.

**GET** asks for a resource. Clicking a link, typing a URL and loading a page all send GET. GET requests should be **safe** — no intended change to stored data — and repeatable: asking twice for the same page should not create two records. Parameters can travel in the URL, after `?`:

```text
/users?sort=name
```

GET requests have no body in ordinary browser use.

**POST** sends data to the server, usually to create or change something. The values travel in the **request body**, not the URL. A form submission that registers a user is a POST. Repeating the same POST can create a second record, so the method makes no promise of safety.

Why the distinction? It encodes intent and lets the browser, caches, proxies and servers behave correctly:

- A GET can be cached, bookmarked, shared as a link and retried freely.
- A POST should not be cached or repeated automatically without care.
- Search engines and link previews follow links (GET) but do not silently submit forms (POST).
- A refresh after a POST may prompt the browser to resubmit data; a refresh of a GET is harmless.

Using the right method also improves safety. If deleting a record happened on GET, an ordinary link, a prefetch or a crawler could trigger it. Changes belong behind POST, and later behind methods such as PUT and DELETE for APIs.

In FastAPI we choose the method with the decorator: `@app.get` or `@app.post`. A path can have both, with different functions, because method plus path identifies a route.

The rule of thumb: **GET to read, POST to submit.**
</details>

<details>
<summary>
Create one GET route and one POST route.
Demonstrate sending information to the POST route.
</summary>

---

Add the two route functions and the `Form` import to your existing `app/main.py`. The complete file for this step is:

```python
from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse

app = FastAPI(title="Webonomicon Users")


@app.get("/message")
def message_form():
    return HTMLResponse("""
        <h1>Send a message</h1>
        <form method="post" action="/message">
            <p>
                <label for="name">Name</label>
                <input type="text" id="name" name="name">
            </p>
            <p>
                <label for="message">Message</label>
                <input type="text" id="message" name="message">
            </p>
            <p><button type="submit">Send</button></p>
        </form>
    """)


@app.post("/message")
def message_submit(name: str = Form(...), message: str = Form(...)):
    return {"name": name, "message": message}
```

What happens:

- The GET route at `/message` returns an HTML form. Its `method="post"` and `action="/message"` mean the browser will send the values to the POST route at the same path.
- Each input has a `name`: `name` and `message`. Those names become the keys in the submitted data.
- The button has `type="submit"`, so clicking it sends the form. A button without that type does nothing by default.
- The POST function declares `name: str = Form(...)`. `Form(...)` tells FastAPI the value comes from the form body rather than the URL. The `...` means the field is required.
- FastAPI matches each parameter to the form field with the same name and passes the text values to the function.
- The function returns a dictionary, which FastAPI sends as JSON. Returning the submitted values proves they arrived.

FastAPI needs the `python-multipart` package to read form bodies. It is included with `fastapi[standard]`; if you installed plain `fastapi`, run `python -m pip install python-multipart`.

Visit `/message` to see the form. Section 45 explains form fields and names in more depth.
</details>

<details>
<summary>
Test both routes and explain the expected responses.
Show how to inspect the request method in browser developer tools.
</summary>

---

**Test the GET route.** Visit `http://127.0.0.1:8000/message`. Expected: an HTML page with a form containing two text inputs and a Send button, status 200, method GET in the terminal log. Nothing is submitted yet.

**Test the POST route.** Fill in a name and a message, then click **Send**. Expected: JSON such as:

```json
{"name": "Ada", "message": "Hello there"}
```

Status 200. The address bar stays at `/message`; the data traveled in the request body, not the URL. In the terminal:

```text
INFO:     127.0.0.1:54321 - "POST /message HTTP/1.1" 200 OK
```

The word POST is the evidence that the form's method reached the server.

**Inspect in developer tools.**

1. Open DevTools (F12, or right-click and choose **Inspect**) and the **Network** tab.
2. Reload `/message`; click the first entry; note **Method: GET**, Status 200 and an empty request body.
3. Submit the form; a new entry appears. Click it; note **Method: POST**, Status 200. Open **Payload** in Chrome or **Request** in Firefox to see the form fields `name` and `message`.
4. Open **Response** to see the returned JSON.

**Common failures:**

- **405 Method Not Allowed on submit** — the form's `method` is wrong, or there is no `@app.post("/message")` route.
- **422 Unprocessable Entity** — a required field is missing from the body. The JSON response names it, for example `{"detail":[{"loc":["body","name"],...}]}`.
- **`Form data requires "python-multipart"`** — install `python-multipart` in the active environment; it is included with `fastapi[standard]`.
- **The URL shows `?name=...` after submit** — the form used `method="get"`; the values became query parameters instead of a body.
- **404 on submit** — the `action` path does not match the POST route.

Success: GET returns the form, POST returns the submitted values as JSON, and the Network tab shows the method changing from GET to POST.
</details>

### Section 45: HTML forms and FastAPI

<details>
<summary>
Explain how HTML forms send information to a web server.
Introduce form fields, input names and submitted values.
</summary>

---

An **HTML form** is the browser's standard way to collect information and send it to a server. It is a container — `<form>` — holding **fields** such as text boxes, email boxes, checkboxes and buttons.

The two attributes that control sending are on `<form>`:

```html
<form method="post" action="/contact">
```

- `method` is the HTTP method: usually `post` for changes, or `get` for a search that only reads.
- `action` is the URL the browser sends the data to.

Each field has a **name**:

```html
<label for="email">Email</label>
<input type="email" id="email" name="email">
```

The `name` is the key in the data the browser sends. The `id` connects the label to the input for clicking and accessibility; it is not sent. The `type` controls the keyboard and basic browser checks, but it does not replace server-side validation.

When the user clicks a submit button, the browser collects each field's `name` and its current **value**, and sends them as a set of pairs. With POST, the pairs go in the request body, encoded as `application/x-www-form-urlencoded`, looking like:

```text
name=Ada&email=ada%40example.com
```

With GET, the same pairs go in the query string: `/contact?name=Ada&email=...`.

On the server, FastAPI reads a field by the name declared in the function:

```python
@app.post("/contact")
def contact(name: str = Form(...), email: str = Form(...)):
    ...
```

The parameter name must match the field's `name`. If they differ, FastAPI sees the field as missing. Each value arrives as text unless another type is requested.

Why it matters: forms are how a browser turns typing into structured data the server can validate and store. Everything from login to registration uses this path.
</details>

<details>
<summary>
Create a contact form that submits a name and email address to FastAPI.
Display the submitted information in the response.
</summary>

---

Add the two route functions and the `html` import to your existing `app/main.py`. The complete file for this step is:

```python
import html

from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse

app = FastAPI(title="Webonomicon Users")


@app.get("/contact")
def contact_form():
    return HTMLResponse("""
        <h1>Contact us</h1>
        <form method="post" action="/contact">
            <p>
                <label for="name">Name</label>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </p>
            <p><button type="submit">Send</button></p>
        </form>
    """)


@app.post("/contact")
def contact_submit(name: str = Form(...), email: str = Form(...)):
    safe_name = html.escape(name)
    safe_email = html.escape(email)
    return HTMLResponse(
        "<h1>Thank you</h1>"
        f"<p>Name: {safe_name}</p>"
        f"<p>Email: {safe_email}</p>"
        "<p><a href='/contact'>Send another</a></p>"
    )
```

What each part does:

- The GET route returns the form. `method="post"` and `action="/contact"` send the fields to the POST route at the same path.
- `<input type="text" name="name">` sends a key called `name`; `id="name"` only connects the label. The email field uses `type="email"`, which nudges the browser's keyboard and checks, but the server still validates.
- `required` asks the browser to block empty submission. It is a convenience, not a security boundary.
- `Form(...)` tells FastAPI to read the value from the form body. The `...` means required; if either key is missing, FastAPI returns 422 before calling the function.
- `html.escape` converts `<`, `>`, `&` and quotes into safe entities so submitted text cannot inject HTML into the page. Always escape user text placed in HTML.
- The response is a new HTML page showing the submitted values.

Run or save the file, visit `/contact`, fill both fields and click Send. The response should show your values. If the POST route receives them but the page shows the wrong ones, compare the form field names with the function parameter names.
</details>

<details>
<summary>
Submit different values and verify that FastAPI receives them correctly.
Explain how to diagnose missing form fields.
</summary>

---

**Test with ordinary values.** Visit `/contact`, enter `Ada` and `ada@example.com`, and click Send. Expected: a page showing `Name: Ada` and `Email: ada@example.com`, status 200, and `POST /contact` in the terminal.

**Test unusual values.** Submit a name containing an apostrophe (`Ada O'Brien`), accented characters (`Zoë`) and a literal `<b>` tag. Expected: each appears exactly as typed, and the `<b>` tag is shown as text rather than rendered in bold. That last check proves `html.escape` is working.

**Test the browser's own check.** Leave a field empty and submit. The browser should block submission and highlight the field because of `required`. This is a convenience, not a guarantee: a script can bypass it, so the server check still matters.

**Test a missing field.** Inspect the request in the Network tab after a submission; the payload should contain both `name` and `email`. To simulate a missing field, create a small HTML page with an input named `full_name` and point it at `/contact`. Expected: `422 Unprocessable Entity`, with a body naming the missing field:

```json
{"detail":[{"type":"missing","loc":["body","name"],...}]}
```

**Diagnose missing fields:**

- **422 with `loc: ["body","name"]`** — the request did not contain `name`. Check the input's `name` attribute; `id` alone is not sent.
- **422 even though the form looks right** — the function parameter is spelled differently from the field. They must match exactly, including case.
- **The URL after submit contains `?name=...`** — the form used `method="get"`, so a handler expecting `Form` sees nothing. Use `method="post"`.
- **404 after submit** — `action` points to a path without a POST route.
- **Only some fields arrive** — inputs outside the `<form>` element are not submitted; the submit button must also be inside it.
- **`Form data requires "python-multipart"`** — install the package in the active environment.
- **A disabled input is missing** — disabled fields are not sent by the browser.

Success: both fields arrive and are displayed, unusual characters are preserved and escaped, an empty submission is stopped by the browser, and a genuinely missing field yields a clear 422 naming it.
</details>

### Section 46: Understanding Pydantic

<details>
<summary>
Introduce Pydantic.
Explain that it checks whether incoming information has the expected structure and data types.
Explain how FastAPI uses it.
</summary>

---

**Pydantic** is a Python library for describing the shape of data and checking that values match. You define a **model** as a class with typed fields:

```python
from pydantic import BaseModel

class UserCreate(BaseModel):
    name: str
    email: str
```

The class is a description, not a database table and not a user. It says: to be a valid user submission, there must be a `name` that is text and an `email` that is text. Pydantic reads the type hints and enforces them.

When you create an instance, Pydantic **validates**:

```python
user = UserCreate(name="Ada", email="ada@example.com")  # valid
UserCreate(name="Ada")  # ValidationError: email is missing
```

Think of a receiving desk with a checklist. The checklist does not care what the parcel contains, only that the required labels are present and readable. Pydantic is that checklist for incoming data.

**How FastAPI uses it.** A route can declare a Pydantic model as a parameter. FastAPI reads the request body, builds the model, and validates it before calling your function. If validation fails, FastAPI returns a **422 Unprocessable Entity** response that names the field and the problem, and your function never runs. If validation succeeds, your function receives a model instance and can use `user.name` and `user.email`.

FastAPI also uses Pydantic models to document request and response shapes, which is why the automatic `/docs` page knows about your data. For form submissions, FastAPI can build the model from form fields with `Annotated[UserCreate, Form()]`, which we use next.

Why it matters: without validation, every function must re-check every field, and each check produces a different error message. With Pydantic, the rule is declared once, the error format is consistent, and the function can trust its inputs. Validation checks shape and type; business rules such as "this email must be unique" remain the database's job.
</details>

<details>
<summary>
Create a simple Pydantic data model for a user with a name and email address.
Use it to validate a submitted request.
</summary>

---

Add the model and routes to your existing `app/main.py`, keeping your other routes. The complete file for this step is:

```python
import html
from typing import Annotated

from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse
from pydantic import BaseModel, EmailStr, Field

app = FastAPI(title="Webonomicon Users")


class UserCreate(BaseModel):
    name: str = Field(min_length=1)
    email: EmailStr


@app.get("/register")
def register_form():
    return HTMLResponse("""
        <h1>Register</h1>
        <form method="post" action="/register">
            <p>
                <label for="name">Name</label>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </p>
            <p><button type="submit">Register</button></p>
        </form>
    """)


@app.post("/register")
def register(user: Annotated[UserCreate, Form()]):
    name = html.escape(user.name)
    email = html.escape(user.email)
    return HTMLResponse(f"<h1>Registered</h1><p>{name} ({email})</p>")
```

What each new part means:

- `class UserCreate(BaseModel)` defines a data model. The class name is ours; the fields are the required structure.
- `name: str = Field(min_length=1)` says the name is text with at least one character. `Field` adds a constraint to a plain type.
- `email: EmailStr` says the email must be text in a valid email address form. `EmailStr` needs the `email-validator` package, which `fastapi[standard]` includes; otherwise install it.
- `Annotated[UserCreate, Form()]` attaches metadata to the type. FastAPI reads `Form()` and takes the data from the submitted form. Without `Form()`, FastAPI would expect a JSON body instead.
- FastAPI builds and validates `UserCreate` before calling `register`. If the data is invalid, it returns 422 and the function never runs. If valid, `user` is a model instance and its fields are available as attributes.
- `html.escape` keeps the returned page safe, as in the previous section.

The form fields are named `name` and `email`, matching the model fields. Submit the form; a valid entry returns the registration page, while an empty name or malformed email is rejected by validation.
</details>

<details>
<summary>
Test valid and invalid data.
Explain the validation response and what information it provides.
</summary>

---

**Valid submission.** Visit `/register`, enter `Ada` and `ada@example.com`, and submit. Expected: the registration page with both values, status 200, and `POST /register` in the terminal.

**Invalid submissions.** The browser's `required` and `type="email"` checks stop some mistakes before they are sent. To test the server, use `curl`, which ignores those checks.

1. **Empty name:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register \
     -d "name=&email=ada@example.com"
   ```
   Expected: `HTTP/1.1 422 Unprocessable Entity`, with JSON naming `name` and reporting that the string is too short.

2. **Malformed email:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register \
     -d "name=Ada&email=not-an-email"
   ```
   Expected: `422`, with `loc` containing `["body","email"]` and a message that the value is not a valid email address.

3. **Missing email:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register \
     -d "name=Ada"
   ```
   Expected: `422`, with `type: "missing"` and `loc: ["body","email"]`.

**What the validation response provides.** The body has a `detail` list, one entry per problem. Each entry includes:

- `loc` — where the problem is, such as `["body","name"]`.
- `msg` — a human-readable explanation.
- `type` — a machine-readable category such as `string_too_short`, `missing` or `value_error`.
- `input` — the value that was rejected, in many cases.

The function was not called and nothing was saved. That is the point of validating before the route runs.

**Common problems:**

- **422 for a normal browser submission** — a form field name does not match a model field, or the form body is not parsed because `python-multipart` is missing.
- **500 mentioning `email-validator`** — install it with `python -m pip install email-validator`, or use `email: str` for now.
- **Sending JSON gets 422** — the route expects form data because of `Form()`. Send form fields or switch the route to a JSON body.
- **Browser blocks the test** — that is the browser's convenience check, not the server's validation; use `curl` to exercise the server.

Success: valid data returns 200; each invalid case returns 422, names the failing field and location, and does not run the route function.
</details>

### Section 47: Connecting FastAPI to SQLite

<details>
<summary>
Explain how a web request can cause Python to retrieve information from SQLite.
Introduce the idea of a database connection used by a route.
Explain how connections and transactions are managed.
</summary>

---

The path from browser to database is indirect but short:

1. The browser sends `GET /users`.
2. Uvicorn passes the request to FastAPI.
3. FastAPI matches the route and calls our function.
4. The function calls a database function in `app/database.py`.
5. That function opens a connection to `database/app.db`, executes SQL, fetches rows and closes the connection.
6. The function returns the rows; the route turns them into HTML or JSON.
7. FastAPI sends the response, and Uvicorn writes it to the network.

A **connection** is an open channel between Python and the database file. In sqlite3, `sqlite3.connect(path)` creates it. Connections are not free: each holds file handles and state, and SQLite allows one writer at a time. So we open one for the work and then close it.

A **transaction** groups changes. Reads need no commit. Writes — `INSERT`, `UPDATE`, `DELETE` — must be committed to become durable; `rollback` cancels them.

Where should the connection live for a request? There are three common choices:

- **A new connection inside each database function** (our choice). Simple, no shared state and no stale connection. Closing it is essential.
- A single global connection reused everywhere. Faster, but risky: SQLite connections are not safely shared across threads, and FastAPI may handle requests concurrently.
- A dependency that opens and closes around a request. More advanced, and useful later if several queries must share one transaction.

Our rule: the route asks a database function; the database function owns the connection and closes it in a `finally` block. That way an error still releases the file.

Connections do not carry browser state. The database is shared; the request is only the trigger. If two requests arrive at once, each opens its own connection, and SQLite serializes writes.
</details>

<details>
<summary>
Connect our FastAPI application to the existing SQLite database.
Create a route that retrieves users and returns their information.
Use our existing database functions.
</summary>

---

`app/database.py` already has `get_users()` from Section 38. Keep it responsible for data access. In `app/main.py`, add these imports and the route function, keeping your existing `app` object and other routes:

```python
import html

from fastapi.responses import HTMLResponse

from app import database


@app.get("/users")
def users_page():
    rows = database.get_users()
    items = []
    for row in rows:
        name = html.escape(row["name"])
        email = html.escape(row["email"])
        created = html.escape(row["created"])
        items.append(
            f"<tr><td>{row['id']}</td><td>{name}</td>"
            f"<td>{email}</td><td>{created}</td></tr>"
        )

    return HTMLResponse(
        "<h1>Users</h1>"
        "<table border='1'>"
        "<tr><th>ID</th><th>Name</th><th>Email</th><th>Created</th></tr>"
        + "".join(items)
        + "</table>"
    )
```

What happens:

- `from app import database` imports our database module. `database.get_users()` calls the function; the route never writes SQL itself.
- `get_users()` opens a connection, executes the SELECT built with PyPika, fetches the rows and closes the connection. FastAPI does not need to know any of that.
- `rows` is a list of `sqlite3.Row` objects, so `row["name"]` reads a column by name.
- `html.escape` protects the page from HTML that might be stored in a name or email. Use it for every value inserted into HTML.
- The table rows are built as strings and joined. `"".join(items)` has no separator, because each item already contains its own tags.
- If the table is empty, the page still works and shows just the headings.

Run the server from the project root so that `DATABASE_PATH = "database/app.db"` resolves. Visit `/users`.

If you prefer JSON for now, the route can simply be:

```python
@app.get("/users.json")
def users_json():
    return [dict(row) for row in database.get_users()]
```

Both routes return the same data; only the presentation differs. The database code stays the same.
</details>

<details>
<summary>
Open the route in a browser and verify that the database records are returned.
Explain how to diagnose database path and connection problems.
</summary>

---

Start the server from the project root and open `http://127.0.0.1:8000/users`.

Expected: an HTML table with headings ID, Name, Email and Created, and one row per user. The rows must match `database/app.db`. Compare with the count directly:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT COUNT(*) FROM users').fetchone()); c.close()"
```

Expected: the count equals the number of table rows. The terminal log shows `GET /users 200`.

If the page shows an empty table, the route works but the database is empty or a different file. Run the count command and compare.

**Diagnose path and connection problems:**

- **`sqlite3.OperationalError: no such table: users`** — connected to a file without the table. `sqlite3.connect` silently creates any missing file. Print the resolved path:
  ```python
  import os
  from app import database
  print(os.path.abspath(database.DATABASE_PATH))
  ```
  Confirm it ends with `database/app.db` inside the project. The path is relative to the working directory, so start Uvicorn from the project root, or make the path absolute based on the file's location.
- **`unable to open database file`** — the `database` folder is missing or not writable. Recreate it and check permissions.
- **`PermissionError` or `database is locked`** — another process holds a write lock. Close other scripts and stray Python processes; SQLite allows one writer at a time.
- **`ModuleNotFoundError: No module named 'app.database'`** — wrong file layout, or the server was started outside the project root. Confirm `app/database.py` exists and the filename is exact.
- **500 Internal Server Error with no table** — read the terminal traceback; the browser response hides it.
- **The table shows old rows** — you are reading a different `.db` file. Two copies can exist if the path changes; search the project for `*.db`.

Success: the browser table's count and contents match the SQLite file, and the terminal logs a 200.
</details>

### Section 48: Saving information through FastAPI

<details>
<summary>
Explain the process of saving browser-submitted information to a database.
Explain the responsibilities of form handling, validation and database execution.
</summary>

---

Saving a submitted form has four stages, each with one owner.

**1. Browser form handling.** The browser collects fields, checks simple constraints such as `required` and `type="email"`, and sends a POST with `name=value` pairs. The browser is a convenience, not a security boundary.

**2. FastAPI form handling.** The route receives the form body. Its parameter declarations decide what is required and how values are converted. If a field is missing or malformed, FastAPI returns 422 and does not call the function.

**3. Validation with Pydantic.** A model states the shape and type of valid data: a non-empty name, a valid email address. Validation checks structure, not business rules. A unique email is a business rule enforced by the database's `UNIQUE` constraint. Password strength would be another rule, checked separately.

**4. Database execution.** The route calls a database function with clean Python values. That function uses a parameterized `INSERT` and commits. SQLite enforces its constraints: primary key, `NOT NULL` and `UNIQUE`. If an insert violates one, sqlite3 raises an exception; the route must catch it and report a friendly message rather than a 500 page.

The boundaries matter: routes handle HTTP and presentation; models handle validation; database functions handle SQL and transactions; the browser handles only convenience. When each part does one job, errors are easy to locate.

Failure can happen at each stage: a missing field stops at FastAPI, an invalid email stops at Pydantic, a duplicate email stops at SQLite, and a connection problem stops at the database function. The response should tell the person which one, without revealing internals.

Never build the `INSERT` by string concatenation. The values are data; binding keeps them separate from SQL code.
</details>

<details>
<summary>
Create a user registration form that sends information to FastAPI and saves a record in SQLite.
Use safe parameterized SQL.
</summary>

---

The database function already exists. In `app/database.py`, `add_user` uses a parameterized `INSERT`:

```python
def add_user(name, email):
    connection = connect()
    try:
        connection.execute(
            "INSERT INTO users (name, email) VALUES (?, ?)",
            (name, email),
        )
        connection.commit()
    finally:
        connection.close()
```

The `?` placeholders keep the values out of the SQL text. Add the registration routes to your existing `app/main.py`, keeping the `/users` route from Section 47. The complete file for this step is:

```python
import html
import sqlite3
from typing import Annotated

from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse, RedirectResponse
from pydantic import BaseModel, EmailStr, Field

from app import database

app = FastAPI(title="Webonomicon Users")


class UserCreate(BaseModel):
    name: str = Field(min_length=1)
    email: EmailStr


@app.get("/register")
def register_form():
    return HTMLResponse("""
        <h1>Register</h1>
        <form method="post" action="/register">
            <p>
                <label for="name">Name</label>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email</label>
                <input type="email" id="email" name="email" required>
            </p>
            <p><button type="submit">Register</button></p>
        </form>
    """)


@app.post("/register")
def register(user: Annotated[UserCreate, Form()]):
    try:
        database.add_user(user.name, user.email)
    except sqlite3.IntegrityError:
        return HTMLResponse(
            "<h1>That email is already registered</h1>"
            "<p><a href='/register'>Try another</a></p>",
            status_code=409,
        )
    return RedirectResponse("/users", status_code=303)
```

What each part does:

- The GET route returns the form. Its field names, `name` and `email`, match the model fields.
- `Annotated[UserCreate, Form()]` makes FastAPI build and validate the model from the form body. Invalid data never reaches the function.
- `database.add_user(...)` passes ordinary Python values to a parameterized statement. No SQL string is built in the route, and no user value is concatenated into SQL.
- The `UNIQUE` constraint on `email` raises `sqlite3.IntegrityError` for a duplicate. The route catches that one case and returns **409 Conflict** with a useful page.
- On success, `RedirectResponse("/users", status_code=303)` answers the POST with a redirect. The browser then sends a GET to `/users`. This is the **Post/Redirect/Get** pattern: refreshing the resulting page does not resubmit the form.
- If `/users` does not exist yet, add the route from Section 47, or redirect to `/` for now.

This route has no SQL of its own. That separation is what keeps the database code safe and testable.
</details>

<details>
<summary>
Submit a new user and verify that the record appears in SQLite.
Submit invalid information and verify that it is rejected.
</summary>

---

**Add a valid user.** Visit `/register`, enter `Katherine Johnson` and `katherine@example.com`, and click Register. Expected: the browser is redirected to `/users`, the new row appears, and the terminal logs `POST /register 303` followed by `GET /users 200`.

Verify in SQLite:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT id, name, email, created FROM users WHERE email = ?', ('katherine@example.com',)).fetchall()); c.close()"
```

Expected: one row with the name, email, a new id and a `created` timestamp.

**Reject invalid information.**

1. **Missing field:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register -d "name=NoEmail"
   ```
   Expected: 422 naming `email`; no row added.

2. **Empty name:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register -d "name=&email=empty@example.com"
   ```
   Expected: 422 naming `name`; no row added.

3. **Malformed email:**
   ```bash
   curl -i -X POST http://127.0.0.1:8000/register -d "name=Bad&email=not-an-email"
   ```
   Expected: 422 naming `email`; no row added.

4. **Duplicate email.** Submit `katherine@example.com` again with a different name. Expected: 409 with the "already registered" page; the row count stays the same.

Confirm after each invalid attempt that the count did not increase:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT COUNT(*) FROM users').fetchone()[0]); c.close()"
```

**Diagnose common problems:**

- **422 for a normal browser submission** — a field name does not match the model field, or `python-multipart` is missing.
- **500 with `UNIQUE constraint failed` in the terminal** — the duplicate error is not caught. Check the `except sqlite3.IntegrityError` clause and that `sqlite3` is imported.
- **No row, but a success page** — `add_user` is writing to another database file, or `commit()` is missing.
- **A row appears but `/users` does not show it** — the route reads a different file; compare `DATABASE_PATH` and restart.
- **The name renders as bold or a link** — escaping was omitted; use `html.escape` wherever user text enters HTML.

Success: valid submissions appear in both SQLite and `/users`; every invalid submission is rejected with 422 or 409 and leaves the row count unchanged.
</details>

### Section 49: First database-backed web application

<details>
<summary>
Explain how the components we have built work together.
Review FastAPI, Python, SQLite, sqlite3 and PyPika.
</summary>

---

Our application now has several layers, each with a clear job.

**Python** is the language for everything: route functions, database functions and validation. It is the common thread.

**FastAPI** is the web framework. It maps HTTP method and path to Python functions, parses form data, calls Pydantic models, converts return values into responses and reports errors. It does not store anything and does not write SQL.

**Pydantic** validates incoming data. It ensures a name is non-empty text and an email looks like an address before our route runs. It checks shape, not uniqueness; the database does that.

**PyPika** builds SQL for reads. It turns Python expressions into a SELECT string, making the query's structure readable. It does not execute anything.

**sqlite3** connects Python to the database file. It executes both hand-written SQL and PyPika-generated SQL, binds parameter values, returns rows and manages transactions.

**SQLite** stores the data in `database/app.db`: tables, rows and constraints. It is the durable memory that survives restarts.

Trace one request: a browser POSTs `/register`; Uvicorn delivers it to FastAPI; FastAPI parses the form and Pydantic validates it; the route calls `database.add_user`; that function opens a connection with sqlite3, sends a parameterized INSERT, commits and closes; FastAPI returns a redirect. A GET `/users` goes browser → FastAPI route → `database.get_users` → PyPika builds a SELECT → sqlite3 executes it → rows → route builds HTML → browser.

The boundaries are the design: routes do HTTP, models validate, the database module knows SQL, and SQLite stores. No layer reaches around another. That is why we can test the database without a browser and change HTML without touching SQL.
</details>

<details>
<summary>
Build a simple web application that allows users to add, view, edit and delete records.
Use our existing technologies and keep the HTML simple.
</summary>

---

First add the two new operations to `app/database.py`. Keep the existing `connect`, `get_users`, `get_user_by_id` and `add_user`, and append:

```python
def update_user(user_id, name, email):
    connection = connect()
    try:
        connection.execute(
            "UPDATE users SET name = ?, email = ? WHERE id = ?",
            (name, email, user_id),
        )
        connection.commit()
    finally:
        connection.close()


def delete_user(user_id):
    connection = connect()
    try:
        connection.execute(
            "DELETE FROM users WHERE id = ?",
            (user_id,),
        )
        connection.commit()
    finally:
        connection.close()
```

Now replace `app/main.py` with the application:

```python
import html
import sqlite3
from typing import Annotated

from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse, RedirectResponse
from pydantic import BaseModel, EmailStr, Field

from app import database

app = FastAPI(title="Webonomicon Users")


class UserCreate(BaseModel):
    name: str = Field(min_length=1)
    email: EmailStr


def page(title, body, status_code=200):
    safe_title = html.escape(title)
    return HTMLResponse(
        "<!doctype html><html><head><meta charset='utf-8'>"
        f"<title>{safe_title}</title></head><body>"
        f"<h1>{safe_title}</h1>{body}"
        "<p><a href='/users'>All users</a> | "
        "<a href='/users/new'>Add a user</a></p>"
        "</body></html>",
        status_code=status_code,
    )


@app.get("/")
def home():
    return RedirectResponse("/users", status_code=303)


@app.get("/users")
def users_page():
    items = []
    for row in database.get_users():
        user_id = row["id"]
        name = html.escape(row["name"])
        email = html.escape(row["email"])
        items.append(
            f"<li>{user_id}: {name} ({email}) "
            f"<a href='/users/{user_id}/edit'>Edit</a> "
            f"<form method='post' action='/users/{user_id}/delete' "
            "style='display:inline'>"
            "<button type='submit'>Delete</button></form></li>"
        )
    return page("Users", "<ul>" + "".join(items) + "</ul>")


@app.get("/users/new")
def new_user_form():
    return page("Add a user", """
        <form method="post" action="/users">
            <p><label>Name
                <input type="text" name="name" required></label></p>
            <p><label>Email
                <input type="email" name="email" required></label></p>
            <p><button type="submit">Add user</button></p>
        </form>
    """)


@app.post("/users")
def create_user(user: Annotated[UserCreate, Form()]):
    try:
        database.add_user(user.name, user.email)
    except sqlite3.IntegrityError:
        return page(
            "Duplicate email",
            "<p>That email is already registered.</p>",
            status_code=409,
        )
    return RedirectResponse("/users", status_code=303)


@app.get("/users/{user_id}/edit")
def edit_user_form(user_id: int):
    row = database.get_user_by_id(user_id)
    if row is None:
        return page("Not found", "<p>No user with that id.</p>", 404)
    return page("Edit user", f"""
        <form method="post" action="/users/{user_id}/edit">
            <p><label>Name
                <input type="text" name="name"
                    value="{html.escape(row['name'])}" required></label></p>
            <p><label>Email
                <input type="email" name="email"
                    value="{html.escape(row['email'])}" required></label></p>
            <p><button type="submit">Save</button></p>
        </form>
    """)


@app.post("/users/{user_id}/edit")
def update_user(user_id: int, user: Annotated[UserCreate, Form()]):
    try:
        database.update_user(user_id, user.name, user.email)
    except sqlite3.IntegrityError:
        return page(
            "Duplicate email",
            "<p>That email belongs to another user.</p>",
            status_code=409,
        )
    return RedirectResponse("/users", status_code=303)


@app.post("/users/{user_id}/delete")
def delete_user(user_id: int):
    database.delete_user(user_id)
    return RedirectResponse("/users", status_code=303)
```

How it works:

- **Create:** `/users/new` shows a form; POST `/users` validates it and calls `add_user`.
- **Read:** `/users` lists every row from `get_users`.
- **Update:** `/users/{id}/edit` shows a prefilled form; POST to the same path calls `update_user`.
- **Delete:** each row has a small form that POSTs to `/users/{id}/delete`. HTML forms support only GET and POST, so a POST route stands in for the DELETE operation.
- The `page` helper keeps the layout in one place and escapes the title. Every value inserted into HTML is escaped.
- Each successful change redirects with status 303, so refreshing the next page does not repeat the change.
- All database access goes through `app/database.py` and parameterized SQL. This is plain HTML and FastAPI; no template or styling framework is used.
</details>

<details>
<summary>
Provide an end-to-end test sequence covering all four operations.
Verify that changes persist after restarting the application.
</summary>

---

Run `uvicorn app.main:app --reload` from the project root and keep the terminal visible.

**1. Create.** Visit `/users/new`, add `Katherine Johnson` and `katherine@example.com`. Expected: redirect to `/users`, the new row listed, and `POST /users 303` then `GET /users 200`. Check SQLite:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT id, name, email FROM users WHERE email = ?', ('katherine@example.com',)).fetchone()); c.close()"
```

Expected: one tuple with the new id and values.

**2. Read.** Visit `/users`; the row appears. Visit `/users/<id>/edit`; the form is prefilled. Visit `/users/9999/edit`; expected: a 404 page saying no user has that id.

**3. Update.** Click Edit, change the name to `Katherine G. Johnson`, and save. Expected: redirect to `/users` with the new name; SQLite shows the same id with the new name, and another row is unchanged.

**4. Delete.** Click Delete on the row. Expected: redirect to `/users`; the row is gone, the count dropped by one, and the other rows remain. The id now returns `None`.

**5. Invalid input.** Submit an existing email. Expected: 409 and an unchanged count. Send an empty name or bad email with `curl`. Expected: 422 and no new row.

**6. Persistence.** Stop the server with Ctrl+C and restart it. Visit `/users`; every create, edit and delete is still reflected. The data lives in `database/app.db`, not in Python's memory.

**Common failures:** a browser change that never reaches SQLite means the route skipped the database module; a database change missing from the page means a different `DATABASE_PATH`; losing data on restart means `commit()` is missing; a delete that empties the table means `WHERE id = ?` was omitted; a 422 on edit means the form and model field names differ.

Success: all four operations work, the database matches the pages, and a restart changes nothing.
</details>

## Phase 6: Introducing htpy

**Objective:** Generate HTML directly from Python instead of using a separate template language.

### Section 50: What is htpy?

<details>
<summary>
Introduce htpy.
Explain that it allows Python to construct HTML elements and pages.
Compare generating HTML using Python functions with writing HTML in separate template files.
Explain why we are choosing htpy rather than Jinja2.
</summary>

---

htpy is a small Python library that lets us build HTML out of ordinary Python objects. Instead of writing markup in a separate file and filling in placeholders, we import elements such as `h1`, `p` and `body` and compose them:

```python
from htpy import h1, p

greeting = h1["Welcome"]
intro = p["This page was built in Python."]
```

Each expression returns an element object. `h1["Welcome"]` means "an `h1` element whose child is the text Welcome". `str(...)` renders the finished HTML.

A **template file** keeps HTML in its own file and uses a template language such as Jinja2 to insert values. The HTML and the Python that supplies values live in two places, and the template has its own syntax (`{{ name }}`, `{% for ... %}`) to learn.

htpy keeps everything in one language. A Python function that returns elements is an ordinary function: it can take arguments, loop, use conditionals, be imported and be tested. Composition replaces template inheritance: a layout function calls a content function.

We choose htpy rather than Jinja2 for three reasons. First, there is one language and one set of tools for a beginner to learn. Second, htpy escapes text and attribute values by default, so accidental broken HTML is less likely. Third, our pages are small, so the extra structure a template engine provides is not needed yet.

The trade-off: htpy is less familiar than Jinja2, and a large amount of static markup can be easier to read in an `.html` file. For our application, reusable Python functions are the better fit.
</details>

<details>
<summary>
Install htpy.
Create a simple Python function that generates a heading and paragraph.
Display the resulting HTML through FastAPI.
</summary>

---

Install htpy into the same virtual environment that runs the application:

```bash
python -m pip install htpy
python -m pip freeze > requirements.txt
```

Now add a page function and a route to `app/main.py`, keeping the routes that already work:

```python
from fastapi import FastAPI
from fastapi.responses import HTMLResponse
from htpy import body, h1, html, p

app = FastAPI(title="Webonomicon Users")


def greeting_page():
    return html[
        body[
            h1["Welcome to Webonomicon"],
            p["This page was generated by Python, not by a template file."],
        ]
    ]


@app.get("/hello-htpy")
def hello_htpy():
    return HTMLResponse(str(greeting_page()))
```

Line by line:

- The htpy imports give us element names as Python objects.
- `greeting_page` returns one nested element tree. Children go inside `[...]`, and their order in the brackets is their order in the HTML.
- Plain strings are text children. htpy escapes them, so text containing `<` cannot break the page.
- `str(greeting_page())` turns the tree into an HTML string.
- `HTMLResponse` tells FastAPI to send that string with the `text/html` content type.
- The path `/hello-htpy` is new, so existing routes are unaffected.

Run Uvicorn from the project root and visit `http://127.0.0.1:8000/hello-htpy`.
</details>

<details>
<summary>
Open the route in a browser and verify that the heading and paragraph display correctly.
Explain how to inspect the generated HTML.
</summary>

---

Start the server from the project root:

```bash
uvicorn app.main:app --reload
```

Open `http://127.0.0.1:8000/hello-htpy`.

Expected result: a large heading reading **Welcome to Webonomicon** and, below it, the paragraph **This page was generated by Python, not by a template file.** You should not see `<h1>` or `<p>` as visible text. The terminal shows `GET /hello-htpy 200`.

To inspect the generated HTML, use either tool:

- **View Source** (right-click the page and choose **View Page Source**, or Ctrl+U / Cmd+U) shows exactly what the server sent.
- **Developer tools → Elements** shows the browser's parsed tree. Right-click the heading and choose **Inspect** to jump to its element.

In View Source, expect a structure like:

```html
<html><body><h1>Welcome to Webonomicon</h1><p>This page was generated by Python, not by a template file.</p></body></html>
```

The Network tab shows the request for `/hello-htpy` with status 200 and a response header `Content-Type: text/html; charset=utf-8`.

If things go wrong:

- `ModuleNotFoundError: No module named 'htpy'` means htpy was installed into a different Python environment. Install it with the same interpreter that launches Uvicorn.
- A 404 means the path is misspelled or the server was started without `--reload`.
- If the tags appear as visible text, the response is being sent as plain text; return it through `HTMLResponse`.

Success: the heading and paragraph render as HTML, and its source matches the elements the Python function built.
</details>

### Section 51: Creating HTML elements

<details>
<summary>
Explain how htpy represents HTML elements.
Introduce element names, nested elements and text content.
</summary>

---

An htpy element is a Python object that represents one HTML tag and its contents. The imported name is the tag name: `h1` becomes `<h1>`, `ul` becomes `<ul>`, and so on. htpy knows which tags are void elements, such as `input`, and which need a closing tag.

Three ideas cover almost everything:

- **Element name.** The Python name selects the HTML tag.
- **Children.** Square brackets `[...]` hold the contents, in order.
- **Text content.** A plain Python string inside the brackets becomes escaped text.

```python
from htpy import body, h1, html, li, p, ul

page = html[
    body[
        h1["Fruit"],
        p["Three items are listed below."],
        ul[
            li["Apples"],
            li["Pears"],
            li["Plums"],
        ],
    ]
]
```

The tree mirrors the HTML: `html` contains `body`; `body` contains the heading, paragraph and list; the list contains three items. When rendered, htpy produces `<h1>Fruit</h1>`, wraps each item in `<li>...</li>`, and so on.

Nesting is just placing one element inside another element's brackets. Whitespace and indentation are for humans; they do not appear in the output. A child can also be a list or generator of elements, which is how we will turn database rows into rows of a table.

Elements are immutable: adding a child creates a new element rather than changing the old one, so components are safe to reuse.

Analogy: building blocks. `li["Apples"]` is one block; placing it in `ul[...]` snaps blocks together. The browser receives the assembled shape.
</details>

<details>
<summary>
Use htpy to create a heading, paragraph, list and button.
Explain the Python syntax.
</summary>

---

Add this function and route to `app/main.py`:

```python
from htpy import body, button, h1, li, p, ul


def sample_elements():
    languages = ["Python", "SQL", "HTML"]
    items = [li[language] for language in languages]
    return body[
        h1["Four elements"],
        p["This paragraph, the list and the button were built by htpy."],
        ul[items],
        button(type="button")["Click me"],
    ]


@app.get("/sample")
def sample():
    return HTMLResponse(str(sample_elements()))
```

What the syntax means:

- `body[...]` is the root element. The comma-separated values inside the brackets are its children, in order.
- `h1["Four elements"]` is an element whose only child is the string.
- `p["..."]` is the same pattern: tag, then brackets, then text.
- `[li[language] for language in languages]` is an ordinary Python list comprehension. It builds one `li` element per language.
- `ul[items]` passes that list as the list's children. htpy expands the list, producing three `<li>` elements rather than one item containing Python list syntax.
- `button(type="button")["Click me"]` passes an attribute in parentheses and the label as a child. `type="button"` says this button performs no form submission.
- `str(...)` renders the tree to HTML, and `HTMLResponse` sends it as `text/html`.

The Python object and the HTML document have the same shape, so it is easy to see which element will contain which.
</details>

<details>
<summary>
Display the generated page in a browser and inspect the resulting HTML.
Verify that the elements are nested correctly.
</summary>

---

Run the server and open `http://127.0.0.1:8000/sample`.

Expected on screen:

- A heading reading **Four elements**.
- A paragraph below it.
- A bulleted list with **Python**, **SQL** and **HTML**, one per bullet.
- A button labelled **Click me** that does nothing when clicked.

Now inspect the response. Open **View Source** (Ctrl+U / Cmd+U) and look for this shape:

```html
<body><h1>Four elements</h1><p>This paragraph, the list and the button were built by htpy.</p><ul><li>Python</li><li>SQL</li><li>HTML</li></ul><button type="button">Click me</button></body>
```

Then open **Developer tools → Elements**. The tree should read:

```text
body
├── h1
├── p
├── ul
│   ├── li
│   ├── li
│   └── li
└── button
```

Verify four things: the three `li` elements are inside `ul`, not beside it; there are exactly three; the `h1` and `p` are siblings before the list; and the button is outside the list.

Common problems:

- **All languages in one bullet** means they were joined into one string instead of being separate elements.
- **List syntax visible on the page** means `str(items)` was passed instead of the `items` list.
- **Tags visible as text** means the response was not sent as HTML.
- **Nesting looks wrong in Elements but right in Source** means a tag was left unclosed; the browser repaired it.

Success: the source matches the tree, and the Elements panel shows the same parent-child relationships.
</details>

### Section 52: HTML attributes

<details>
<summary>
Explain HTML attributes.
Introduce IDs, classes, links, input types and form attributes.
Explain how htpy represents these attributes.
</summary>

---

An **attribute** is extra information attached to an element and written inside its opening tag as `name="value"`. Attributes do not appear as page text; they configure the element.

The ones we use most:

- `id` gives one element a unique name on the page. A document must not contain two identical ids.
- `class` gives an element one or more group names, separated by spaces. Many elements can share a class.
- `href` on an `<a>` element holds the destination URL.
- `type` on an `<input>` selects the control: text, email, password, number and so on. On a button it selects submit or ordinary button behaviour.
- `action` and `method` on a `<form>` decide where the form is sent and whether it uses GET or POST.
- `name` on an input is the key under which the value reaches the server, so it must match what FastAPI expects.

Analogy: `id` is a person's unique legal name; `class` is team membership. One person has one legal name but can belong to several teams.

In htpy, attributes are keyword arguments in parentheses before the children:

```python
a(href="/users", class_="primary")["Users"]
input(type="email", id="email", name="email", required=True)
```

Python reserves `class` and `for`, so htpy uses a trailing underscore: `class_` and `for_`. Boolean attributes use `True`; `False` or `None` leaves the attribute out. `required=True` renders just `required`. htpy escapes attribute values, so quotes and angle brackets in a value are safe.
</details>

<details>
<summary>
Create a link, button and form using htpy.
Add appropriate attributes to each element.
</summary>

---

Add this page to `app/main.py`:

```python
from htpy import a, body, button, form, h1, input, label, p


def controls_page():
    return body[
        h1["Controls"],
        p[
            a(href="/users", id="users-link")["See all users"],
        ],
        form(method="post", action="/users")[
            p[
                label(for_="name")["Name"],
                input(type="text", id="name", name="name", required=True),
            ],
            p[
                label(for_="email")["Email"],
                input(type="email", id="email", name="email", required=True),
            ],
            p[button(type="submit", class_="action")["Add user"]],
        ],
        p[button(type="button", class_="muted")["Do nothing"]],
    ]


@app.get("/controls")
def controls():
    return HTMLResponse(str(controls_page()))
```

Why each attribute is there:

- **The link.** `href="/users"` is the destination; `id="users-link"` gives it a unique name for testing or styling.
- **The form.** `method="post"` sends the values in a request body instead of the URL. `action="/users"` matches the existing POST route, which validates `name` and `email`.
- **The inputs.** `type="email"` lets the browser check the shape of the address; `name` is the key FastAPI receives; `id` is the target for the label; `required=True` makes the field mandatory.
- **The labels.** `for_="name"` must equal the input's `id`. Clicking the label then focuses the field, which also helps keyboard and screen-reader users.
- **The buttons.** A `type="submit"` button inside the form sends it. The second button sits outside the form and uses `type="button"`, so it triggers no submission.

The `class_` values are hooks for styling later; they have no effect yet.
</details>

<details>
<summary>
Inspect the generated HTML and verify that all attributes have the expected values.
Click the link and test the form.
</summary>

---

Open `http://127.0.0.1:8000/controls` and inspect the source. Confirm each of these:

- The link is `<a href="/users" id="users-link">See all users</a>`.
- The form is `<form method="post" action="/users">`.
- The name input has `type="text" id="name" name="name" required`; `required` appears with no value.
- The email input has `type="email" id="email" name="email" required`.
- Each `<label>` has `for` matching an input `id`.
- The first button has `type="submit"`; the second has `type="button"`.

Click **See all users**. Expected: the browser navigates to `/users`, the terminal logs `GET /users 200`, and the Back button returns you to `/controls`.

Test the form:

1. Submit it empty. The browser blocks submission and marks the name field; no request is sent.
2. Enter a name and a valid email, then submit. Expected: a POST to `/users`, a 303 redirect, and a new row on the users page. The Network tab shows the form data as `name=...` and `email=...`.
3. Enter `not-an-email`. The browser rejects it, or FastAPI returns 422 if browser validation is bypassed.
4. Use an email that already exists. Expected: the route returns 409 rather than crashing.

Common errors:

- `TypeError` about `class` or `for` means the trailing underscore was omitted; use `class_` and `for_`.
- A missing `name` attribute produces a 422, because FastAPI receives no field.
- A 404 means `action` is misspelled; a 405 means the route exists with a different method.
- Clicking a label that focuses the wrong field means `for_` and `id` do not match.

Success: every attribute appears as intended, the link navigates, and the form reaches the route with both values.
</details>

### Section 53: Nested HTML structures

<details>
<summary>
Explain how webpages contain nested elements.
Use an example of a page containing a header, navigation, main section and footer.
</summary>

---

A webpage is a tree of elements inside other elements. The outer element is the parent; the elements inside it are children. Most of the visible page lives inside `<body>`, which sits inside `<html>`, beside `<head>`.

Our page shape will be:

```text
html
├── head
│   ├── meta
│   └── title
└── body
    ├── header
    │   ├── h1
    │   └── nav
    ├── main
    │   └── section
    └── footer
```

Each of the four body sections has a meaning that browsers and assistive technology understand:

- **header** holds introductory material at the top of the page.
- **nav** holds the links that move between pages. It often sits inside the header.
- **main** holds the page's primary content. Use one `main` per page.
- **footer** holds closing information: copyright, contact details, secondary links.

The order matters: header first, then main, then footer. The nesting matters too: the `nav` belongs inside the `header`, and the page content belongs inside `main`, not floating beside it.

In htpy the same tree is written directly:

```python
html[
    head[title["My page"]],
    body[
        header[h1["Site name"], nav[...]],
        main[...],
        footer[...],
    ],
]
```

Analogy: a document outline. The heading, sections and closing note have places; putting a conclusion in the middle confuses the reader. Semantic HTML gives the page that outline in a form software can read. This structure also gives CSS reliable containers and makes keyboard navigation easier.
</details>

<details>
<summary>
Create a Python function using htpy that generates a complete basic page layout.
</summary>

---

Add this function and route to `app/main.py`:

```python
from htpy import (
    a, body, footer, h1, h2, head, header, html, main, meta, nav, p, title,
)


def basic_page(title_text="Webonomicon"):
    return html[
        head[
            meta(charset="utf-8"),
            title[title_text],
        ],
        body[
            header[
                h1[title_text],
                nav[
                    a(href="/")["Home"],
                    a(href="/users")["Users"],
                ],
            ],
            main[
                h2["Page content"],
                p["This is the main section of the page."],
            ],
            footer[
                p["Webonomicon — built while learning."],
            ],
        ],
    ]


@app.get("/basic-page")
def basic_page_route():
    return HTMLResponse(str(basic_page()))
```

How the function is organized:

- `head` contains information about the document. `meta(charset="utf-8")` declares the character encoding; `title[title_text]` sets the browser-tab text. Neither appears in the page body.
- `body` contains everything visible.
- `header` holds the site heading and the `nav` element with the page links.
- `main` holds the content unique to this page. It uses `h2` because the page's main `h1` is in the header.
- `footer` holds the closing note.

The function takes a title as an argument, so the same shape can be reused for another page. The page order in the Python tree is the order in the HTML: header, main, footer.
</details>

<details>
<summary>
Display the page and inspect the generated HTML.
Verify that all sections appear in the correct order.
</summary>

---

Open `http://127.0.0.1:8000/basic-page`.

Expected on screen, from top to bottom:

1. The heading **Webonomicon**.
2. Two links, **Home** and **Users**, directly below it.
3. The heading **Page content** and a paragraph.
4. A footer line reading **Webonomicon — built while learning.**

The browser tab should read **Webonomicon**. The head content is not visible on the page.

Now inspect the source. Expected order inside `<body>`:

```text
<header>
  <h1>Webonomicon</h1>
  <nav>
    <a href="/">Home</a>
    <a href="/users">Users</a>
  </nav>
</header>
<main>
  <h2>Page content</h2>
  <p>This is the main section of the page.</p>
</main>
<footer>
  <p>Webonomicon — built while learning.</p>
</footer>
```

Check that `nav` is inside `header`, that `main` starts after `</header>` and closes before `<footer>`, and that all three sections are inside `body`.

The Elements panel should show the same parent-child tree. It can differ from View Source in one way: if a tag is missing, the browser repairs the tree, so Elements shows the repaired version. Trust Elements for what the browser built, and Source for what the server sent.

If the footer appears above the content, its position in the Python list is wrong. If the nav links sit beside the header rather than inside it, the `nav` was placed outside the `header` brackets. If the title is visible in the page body, `title` was placed inside `body` instead of `head`.

Success: the four landmarks appear in header → main → footer order and are nested as described.
</details>

### Section 54: Reusable page layouts

<details>
<summary>
Explain why applications reuse common page layouts.
Introduce reusable Python functions and explain how they reduce duplication.
</summary>

---

Every page in our application needs the same frame: a site heading, the navigation links, a main content area and a footer. Copying that frame into every page creates several problems.

- **Changes multiply.** Adding one navigation link means editing every page and hoping none was missed.
- **Pages drift.** Small differences creep in: one page has an old footer, another a different heading order.
- **Mistakes repeat.** A missing landmark or an unclosed tag is copied along with everything else.
- **Reading the code gets harder.** The interesting part of a page is its content, but it is buried in repeated boilerplate.

A **layout function** solves this. It is an ordinary Python function that takes the page-specific pieces as arguments and returns the complete page:

```python
def layout(page_title, content):
    return html[
        head[title[page_title]],
        body[
            header[h1["Webonomicon"], nav[...]],
            main[content],
            footer[p["A learning application."]],
        ],
    ]
```

The frame is written once. Each page calls it with a different title and content. If the navigation changes, we edit the layout and every page changes together. The function is also testable: call it and inspect the returned tree without starting a server.

Analogy: a printed letterhead. The organisation name and address stay the same; each letter supplies a date and body. Reusing the letterhead does not make the letters identical.

Functions reduce duplication through **parameters** and **composition**: parameters carry what varies, and calling one function from another builds larger structures from smaller ones.
</details>

<details>
<summary>
Create a reusable layout function containing the application header, navigation, main content and footer.
Use it on two different pages.
</summary>

---

In `app/main.py`, define one layout function and two pages that use it:

```python
from htpy import (
    a, body, footer, h1, h2, head, header, html, main, meta, nav, p, title,
)


def layout(page_title, content):
    return html[
        head[
            meta(charset="utf-8"),
            title[page_title],
        ],
        body[
            header[
                h1["Webonomicon"],
                nav[
                    a(href="/")["Home"],
                    a(href="/about")["About"],
                ],
            ],
            main[content],
            footer[p["A learning application."]],
        ],
    ]


@app.get("/")
def home_page():
    return HTMLResponse(str(layout("Home", [
        h2["Welcome"],
        p["This is the home page."],
    ])))


@app.get("/about")
def about_page():
    return HTMLResponse(str(layout("About", [
        h2["About this project"],
        p["This page shares the layout and changes only the content."],
    ])))
```

How it works:

- `layout` takes two values: the page title and the content for `main`.
- `title[page_title]` puts the title in the browser tab.
- `main[content]` inserts the page-specific elements. A list of children is expanded, so both elements appear inside `main`.
- Each route calls `layout` with different arguments, then renders the result. Neither route repeats the header, navigation or footer.
- If your application already has a `/` route, replace its body with this call rather than adding a duplicate route.

The same function is now the single definition of the page frame.
</details>

<details>
<summary>
Open both pages.
Verify that they share the same layout but display different main content.
</summary>

---

Open `/` and then `/about`.

Expected: both pages show the site heading **Webonomicon**, the navigation links **Home** and **About**, and the footer **A learning application.** Only the main area differs: **Welcome** on the home page, **About this project** on the About page. The browser tab reads **Home** and **About** respectively.

Inspect both sources side by side. Everything outside `<main>` should be identical except for the `<title>` text. Inside `<main>`, the heading and paragraph differ. Check that the navigation appears in the same position on both pages and that the footer follows `</main>` on both.

A quick proof that the layout is shared: edit the footer text inside `layout`, save, and reload both pages. Both should show the new footer after one edit. Revert the change afterward if you wish.

Common problems:

- **Literal `<h2>` visible in the page** means the content was passed as a string rather than as elements. htpy escapes strings, which is correct for text but not a way to inject markup.
- **One page has no navigation** means that page was built directly instead of calling `layout`.
- **Both pages show the same heading** means the content argument was copied but not changed.
- **The tab title never changes** means `page_title` was not passed to `title[...]`.

Success: one layout definition, two visibly different content areas, and identical frames everywhere else.
</details>

### Section 55: Reusable HTML components

<details>
<summary>
Explain reusable interface components.
Use buttons, form fields and notification messages as examples.
</summary>

---

A **component** is a reusable piece of the interface with its own markup and a small set of inputs. The layout from the previous section frames a whole page; components fill that frame. Typical components are:

- **A button.** Inputs: the label and whether it is a primary, secondary or dangerous action. Output: a correctly typed `<button>` with the right classes.
- **A form field.** Inputs: the field name, its visible label and the input type. Output: a matching `<label>` and `<input>` pair.
- **A notification.** Inputs: the message and its level (success, warning, error, information). Output: a styled message block.

Each component is a Python function that accepts information and returns htpy elements. That has several benefits:

- **Consistency.** Every save button and every labelled field is built the same way.
- **One place to change.** Adding an attribute or class in the component updates every use.
- **Readable pages.** A page reads as "heading, notification, form of three fields, submit button" instead of a wall of tags.
- **Testable pieces.** Call the function and compare its output without a browser.

Analogy: a set of standard cabinet hinges. A cabinet maker does not file a new hinge for every door; the same hinge is used everywhere and improves in one place.

Components compose: a page function calls component functions, and a layout function holds the result. Keep components small and focused. If a function needs a dozen arguments, it probably represents more than one component.
</details>

<details>
<summary>
Create reusable htpy functions for buttons, form fields and notifications.
Explain how each function accepts information and produces HTML.
</summary>

---

Create `app/components.py` with three functions:

```python
from htpy import button, div, input, label, p


def button_component(text, kind="action", button_type="submit"):
    return button(type=button_type, class_=f"button {kind}")[text]


def field(name, label_text, input_type="text", value=""):
    return div(class_="field")[
        label(for_=name)[label_text],
        input(type=input_type, id=name, name=name, value=value, required=True),
    ]


def notification(message, level="info"):
    return div(class_=f"notification {level}", role="status")[
        p[message],
    ]
```

How each function accepts information and produces HTML:

- **`button_component`** takes the visible `text`, a `kind` used as a styling class, and `button_type`. It returns one `button` element. The text becomes its child, and htpy escapes it. Giving `button_type="button"` produces a button that does not submit a form.
- **`field`** takes the field `name`, the human-readable `label_text`, the `input_type` and an optional starting `value`. It returns a `div` containing a `label` and an `input`. The same `name` is used for the input's `id` and `name`, so the label targets the field and the server receives the expected key. The value is escaped by htpy, which matters on an edit form.
- **`notification`** takes a `message` and a `level`. It returns a `div` whose classes identify the level, containing a paragraph. `role="status"` lets assistive technology treat it as an update.

None of these functions queries a database or starts a response. They are pure builders: information in, element tree out.
</details>

<details>
<summary>
Use the same components on multiple pages.
Verify that changing the component function updates every place where it is used.
</summary>

---

Import the components and use them on both pages:

```python
from app import components


@app.get("/")
def home_page():
    return HTMLResponse(str(layout("Home", [
        h2["Welcome"],
        components.notification("The home page loaded successfully.", "success"),
        components.field("name", "Your name"),
        components.button_component("Example action", "primary", "button"),
    ])))


@app.get("/about")
def about_page():
    return HTMLResponse(str(layout("About", [
        h2["About this project"],
        components.notification("This page shares the same components.", "info"),
        components.field("email", "Email address", "email"),
        components.button_component("Example action", "primary", "button"),
    ])))
```

Both pages now contain the same button component and the same field component. The arguments differ, so the visible labels and field names differ, but the markup comes from one definition.

To verify that changes propagate:

1. Open both `/` and `/about` and inspect one button in each. Both carry the class `button primary`.
2. Edit `button_component` in `app/components.py` so the class becomes `f"button {kind} shared"`.
3. Save. With `--reload` running, reload both pages.
4. Inspect both buttons again. Both now show `button primary shared`. No page file was edited.

Try the same with `field`: change its wrapping `div` class from `field` to `form-field`, reload both pages, and confirm both fields changed.

If only one page changes, it was probably edited directly rather than through the component. If neither changes, the server did not reload, or the page imports a different module. Success: one edit in `app/components.py` visibly updates every place the component is used.
</details>

### Section 56: Display database records with htpy

<details>
<summary>
Explain how information retrieved from SQLite can be displayed as HTML.
Introduce the idea of looping through database records while generating elements.
</summary>

---

The path from database to screen has four steps:

1. The route calls a function in `app/database.py`, such as `get_users()`.
2. That function opens a connection, runs the SELECT built with PyPika, fetches the rows and closes the connection.
3. The route passes the rows to a page function.
4. The page function loops over the rows and builds one HTML element per record.

Each row is a `sqlite3.Row`, so a column is read by name: `row["name"]`. The route and the page should not write SQL; the database module already owns that job.

The important new idea is **generating elements in a loop**. A table has one fixed header and a varying number of body rows. We write the header once, then build a list of `tr` elements with a comprehension:

```python
rows = [
    tr[td[str(row["id"])], td[row["name"]]]
    for row in database.get_users()
]
table_element = table[thead[tr[th["ID"], th["Name"]]], tbody[rows]]
```

If the list is empty, the table still renders with only its headings. Decide what an empty result should look like: an empty table or a friendly message.

htpy escapes every database value, so a name containing `<b>` appears as text rather than becoming markup. Numeric values are converted with `str(...)` because they become text children.

Analogy: mail merge. One letter template plus a list of addresses produces one personalized letter per address. Here, one row template plus a list of database rows produces one table row per record.

This is **server-side rendering**: FastAPI assembles the finished HTML and the browser displays it. No JavaScript is needed to show the data.
</details>

<details>
<summary>
Create a user table using htpy.
Retrieve users from SQLite and generate one table row for each user.
</summary>

---

Add these imports and the table function to `app/main.py`:

```python
from htpy import h2, p, table, tbody, td, th, thead, tr

from app import database


def users_table(rows):
    header = thead[
        tr[
            th(scope="col")["ID"],
            th(scope="col")["Name"],
            th(scope="col")["Email"],
            th(scope="col")["Created"],
        ]
    ]
    body_rows = [
        tr[
            td[str(row["id"])],
            td[row["name"]],
            td[row["email"]],
            td[str(row["created"])],
        ]
        for row in rows
    ]
    return table(class_="striped")[header, tbody[body_rows]]


@app.get("/users-htpy")
def users_htpy_page():
    rows = database.get_users()
    if rows:
        content = [h2["Users"], users_table(rows)]
    else:
        content = [h2["Users"], p["No users have been added yet."]]
    return HTMLResponse(str(layout("Users", content)))
```

What each part does:

- `database.get_users()` returns a list of rows. The route does not write SQL and does not build HTML.
- `users_table` receives the rows as an argument, which makes it easy to test with fake data.
- The header row is written once, with `th(scope="col")` marking each heading as a column header.
- The list comprehension creates one `tr` per record. `str(row["id"])` and `str(row["created"])` convert numbers to text.
- `tbody[body_rows]` expands the list into the body of the table.
- `table(class_="striped")` adds a styling hook that we will use later.
- If there are no rows, the page shows a message instead of an empty table.

The existing `/users` route can remain while you compare them.
</details>

<details>
<summary>
Compare the records in SQLite with the rows displayed in the browser.
Verify that all records appear correctly.
</summary>

---

Start the server and open `/users-htpy`. In another terminal, read the same records directly:

```bash
python3 -c "import sqlite3; c = sqlite3.connect('database/app.db'); print(c.execute('SELECT id, name, email, created FROM users ORDER BY id').fetchall()); c.close()"
```

Expected: the number of table body rows equals the number of tuples printed. Every id, name, email and created value should match. The order may differ unless the query orders the rows; compare by id rather than by position.

You can count rendered rows in the browser console:

```javascript
document.querySelectorAll("table tbody tr").length
```

Expected: the same count as `SELECT COUNT(*) FROM users`.

Now test a change. Add a user through `/users/new`, return to `/users-htpy`, and reload. The new record should appear without any Python change. This proves the page is reading live data, not a hard-coded list.

Common problems:

- **`no such table: users`** means the route connected to the wrong database file. Start the server from the project root and print `database.DATABASE_PATH`.
- **Headings appear, body is empty** means `get_users()` returned no rows, or the page checked the wrong variable.
- **Only one record appears** means the database function returns a single row rather than a list.
- **Values look escaped in View Source** is expected for characters such as `&` and `<`; the browser displays them correctly.
- **Extra whitespace or line breaks** comes from indentation in the Python source and does not affect the data.

Success: the browser rows and the SQLite rows agree in count and contents, and a newly added record appears after reload.
</details>

### Section 57: Forms using htpy

<details>
<summary>
Explain how htpy can generate HTML forms.
Review input fields, labels, form actions and submission methods.
</summary>

---

A form is an element tree like any other. htpy builds it with the same `form`, `input`, `label` and `button` elements:

```python
form(method="post", action="/users")[
    label(for_="name")["Name"],
    input(type="text", id="name", name="name", required=True),
    button(type="submit")["Add user"],
]
```

The parts to review:

- **`action`** is the URL that receives the submission. It must match a FastAPI route path.
- **`method`** is how the data travels. `POST` sends it in the request body and is correct for creating or changing data. `GET` puts it in the URL and is for searches and links.
- **`type`** on an input selects the control and browser checks: `text`, `email`, `password`, `number`.
- **`id`** links a label to a field. **`name`** is the key the server receives. Both matter, for different reasons.
- **`value`** pre-fills a field, which is how an edit form shows existing data.
- **`required=True`** adds the HTML `required` attribute, so the browser blocks an empty submission.
- **`type="submit"`** makes a button send the form; a button without it inside a form also submits, so be explicit.

Browser validation is a convenience, not a guarantee. Someone can bypass it, so FastAPI and Pydantic must still validate the data.

Generating forms with htpy has concrete benefits: field names and labels stay together, pre-filled values are escaped automatically, and a reusable field component prevents one form from drifting from another.

Analogy: a paper form with labeled boxes and a mailing address in the corner. The labels help the person; the address decides where the completed form goes.
</details>

<details>
<summary>
Replace one existing HTML form with a form generated by htpy.
Connect it to the existing FastAPI route.
</summary>

---

We will replace the `/users/new` form from Section 49. The POST handler at `/users` stays exactly as it is; only the GET page changes.

In `app/main.py`, import the pieces and write:

```python
from htpy import button, form

from app import components


def registration_form():
    return form(method="post", action="/users")[
        components.field("name", "Name"),
        components.field("email", "Email", "email"),
        button(type="submit", class_="button primary")["Add user"],
    ]


@app.get("/users/new")
def new_user_form():
    return HTMLResponse(str(layout("Add a user", [
        h2["Add a user"],
        registration_form(),
    ])))
```

Replace the old `@app.get("/users/new")` function that returned a hand-written HTML string. Do not change `@app.post("/users")`.

Why it connects correctly:

- `action="/users"` is the URL of the existing POST route.
- `method="post"` selects that route instead of the GET `/users` listing.
- `components.field("name", "Name")` produces `name="name"`; `components.field("email", "Email", "email")` produces `name="email"`. Those are the two fields expected by the `UserCreate` model.
- The submit button sends the form because its type is `submit`.

If your application uses `/register` instead of `/users/new`, keep that path and use its matching POST URL in `action`. The important rule is that `action` and `method` together identify the route.
</details>

<details>
<summary>
Submit the form and verify that FastAPI receives the information and processes it correctly.
</summary>

---

1. Open `/users/new`. Confirm the page shows two labelled fields and a submit button.
2. Enter a name and a new email address, then submit.
3. Expected: the browser POSTs to `/users`, the terminal logs `POST /users 303` followed by `GET /users 200`, and the users page lists the new record.
4. Confirm in SQLite:

```bash
python3 -c "import sqlite3; c = sqlite3.connect('database/app.db'); print(c.execute('SELECT id, name, email FROM users WHERE email = ?', ('the-email-you-used',)).fetchone()); c.close()"
```

Expected: one tuple containing the name and email you entered.

5. In the Network tab, open the POST request and check **Payload** or **Form Data**. It should contain `name=...` and `email=...`.

Now test the failure paths:

- **Empty name:** the browser blocks submission and focuses the field. No request is sent.
- **Malformed email:** the browser rejects it; if you bypass the browser with `curl`, FastAPI returns 422.
- **Duplicate email:** the route catches the database error and returns 409 with a friendly message.
- **Missing field:** a request with only `name` returns 422, because the model requires `email`.

Common problems and diagnoses:

- **405 Method Not Allowed:** `method` in the form does not match the route, or `action` points at a GET-only page.
- **404 Not Found:** `action` is misspelled or lacks the leading slash.
- **422 with "field required":** the input's `name` does not match the Pydantic field; inspect the Network payload.
- **The record never reaches SQLite:** check the POST route still calls `database.add_user` and commits.

Success: the form reaches the existing route unchanged, the database gains exactly one record, and invalid input produces a clear failure rather than a crash.
</details>

### Section 58: Generating partial HTML

<details>
<summary>
Explain the difference between a complete HTML page and a small HTML fragment.
Explain why returning only part of a page can be useful.
</summary>

---

A **complete HTML page** includes the document shell: `<!doctype html>`, `<html>`, a `<head>` with its title and stylesheet links, and a `<body>` containing everything visible. Our `layout` function builds one.

An **HTML fragment** is a smaller subtree with no shell: a `<ul>`, a `<table>`, a form, or a notification block. It is valid HTML on its own, but it is not a complete document. A fragment must not contain `<html>`, `<head>` or `<body>`.

Both kinds of response use the same content type, `text/html`. The difference is scope.

Fragments are useful for several reasons:

- **Reuse.** A `user_list` function can be embedded inside a full page today and returned by itself from another route. There is one definition of the list.
- **Composition.** Pages are built by combining small fragments, which keeps each function focused.
- **Smaller responses.** When a client needs only the list, sending the navigation, footer and stylesheet link again is wasted work.
- **Clear testing.** A fragment can be requested directly and inspected without the surrounding page.

Analogy: a binder page versus the whole binder. The page is meaningful by itself, but it does not contain the binder's cover, index tabs and back pocket.

One caution: a browser asked to display a bare fragment will still show it, and its Elements panel may insert `<html>` and `<body>` wrappers. Those wrappers are the browser's repair, not part of the response. Use View Source or the Network tab to see what the server actually sent.
</details>

<details>
<summary>
Create a Python function that generates only the user list portion of our application.
Create a FastAPI route that returns this fragment.
</summary>

---

Add this function and route to `app/main.py`:

```python
from htpy import li, p, ul


def user_list(rows):
    if not rows:
        return p["No users found."]
    items = [
        li[f"{row['name']} ({row['email']})"]
        for row in rows
    ]
    return ul(class_="user-list")[items]


@app.get("/users/list")
def users_list_fragment():
    return HTMLResponse(str(user_list(database.get_users())))
```

What makes this a fragment:

- The function returns either a `ul` or a `p`. It never returns `html`, `head` or `body`.
- It does not call `layout`, so no navigation, footer or stylesheet link is included.
- The route renders that single element with `str(...)` and returns it through `HTMLResponse`.

The function is reusable in two ways. Requested through `/users/list`, it is the whole response. Inside a full page, the same function can supply part of the main content:

```python
return HTMLResponse(str(layout("Users", [
    h2["Users"],
    user_list(database.get_users()),
])))
```

The same element tree works in both places because it does not know or care what surrounds it.

The values in the list are database data. The f-string creates text, and htpy escapes it, so a name containing markup is displayed rather than interpreted.

If you want a more structured fragment later, change the function to return a table. The route stays the same because only the function's output changes.
</details>

<details>
<summary>
Inspect the response and verify that it contains only the user list rather than a complete page.
</summary>

---

Open `http://127.0.0.1:8000/users/list`.

Expected on screen: a bulleted list with one entry per user, each showing the name and email in parentheses. There should be no site heading, no navigation links and no footer. If the database is empty, you should see the single sentence **No users found.**

Now inspect the raw response, not just the rendered page:

1. Choose **View Page Source**. The entire source should be one of:

   ```html
   <ul class="user-list"><li>Ada Lovelace (ada@example.com)</li>...</ul>
   ```

   or

   ```html
   <p>No users found.</p>
   ```

   It must not contain `<!doctype`, `<html>`, `<head>` or `<body>`.

2. Open the Network tab, reload, click the `/users/list` request and open **Response**. It should show the same fragment.

3. Compare with `/users-htpy`, which is a complete page and does include the layout elements.

A subtlety: the Elements panel may show `<html><head></head><body><ul>...` even for this response. That is the browser wrapping a fragment so it can display it. View Source and the Network response show what the server actually sent, so use those for verification.

Common problems:

- **The fragment page looks like a full application page** means `layout` was called inside `user_list` or the route.
- **Nothing renders or the page shows a Python list** means the list was returned without rendering it to text first.
- **A 500 error** means the route or `user_list` raised; read the server traceback.
- **No records** could be an empty database rather than a broken fragment; check `/users-htpy`.

Success: the response body begins with `<ul` or `<p`, contains only the list markup, and has no document shell.
</details>

### Section 59: Consolidate htpy

<details>
<summary>
Review how htpy generates HTML and how it integrates with FastAPI.
Explain its advantages and limitations.
</summary>

---

htpy turns Python expressions into an element tree. Imports such as `h1`, `p` and `form` are element objects. Attributes go in parentheses, children go in square brackets, and `str(...)` renders the finished tree to HTML. FastAPI integrates at the edge: a route calls a page function, renders its result and returns an `HTMLResponse`. FastAPI handles HTTP; htpy handles markup.

**Advantages:**

- One language and one toolchain. Loops, conditionals, functions and imports work as they do everywhere else in the project.
- Composition. Layout functions and components replace template inheritance and includes, and they are ordinary, testable Python.
- Escaping by default. Text and attribute values are escaped unless explicitly marked as trusted, which reduces a whole class of HTML-injection mistakes.
- Refactoring support. Renaming a component or moving a page is the same operation as any other Python edit, and editors can follow it.
- Fewer moving parts. There is no template directory, template loader or second syntax to configure.

**Limitations:**

- Markup embedded in Python is more verbose than plain HTML, especially for large static sections.
- Designers who do not write Python may find templates easier to edit.
- There is no separate template reloading; the Python server must reload after a change.
- The ecosystem and number of online examples are smaller than Jinja2's.
- It is easy to mix business logic into page functions unless the database and route boundaries are kept.

For our small, database-driven pages, these trade-offs favour htpy. The advantages are concrete today; the limitations mostly appear with large design-heavy sites or teams split between Python and non-Python editors.
</details>

<details>
<summary>
Convert the remaining application pages to use htpy.
Remove Jinja2 and unnecessary template files if any were introduced.
</summary>

---

Gather the page-building code into `app/pages.py` and leave the routes in `app/main.py` as thin handlers. Keep the small pieces in `app/components.py` from Section 55.

In `app/pages.py`, move `layout` and every page function:

```python
from htpy import a, body, footer, h1, h2, head, header, html, li, main, meta, nav, p, title, ul

from app import components


def layout(page_title, content):
    return html[
        head[meta(charset="utf-8"), title[page_title]],
        body[
            header[
                h1["Webonomicon"],
                nav[a(href="/")["Home"], a(href="/about")["About"]],
            ],
            main[content],
            footer[p["A learning application."]],
        ],
    ]


def home_page():
    return layout("Home", [h2["Welcome"], p["This is the home page."]])


def users_page(rows):
    if not rows:
        return layout("Users", [h2["Users"], p["No users found."]])
    items = [li[f"{row['name']} ({row['email']})"] for row in rows]
    return layout("Users", [h2["Users"], ul[items]])
```

Then `app/main.py` becomes routing only:

```python
from fastapi import FastAPI
from fastapi.responses import HTMLResponse

from app import database, pages

app = FastAPI(title="Webonomicon Users")


@app.get("/")
def home_page():
    return HTMLResponse(str(pages.home_page()))


@app.get("/users")
def users_page():
    return HTMLResponse(str(pages.users_page(database.get_users())))
```

Move the remaining page functions the same way: the route queries the database and passes plain rows to a page function. Keep route paths and methods unchanged.

**About Jinja2:** no Jinja2 dependency was introduced anywhere in this curriculum, and no template files were created. There is nothing to remove. If a `jinja2` line appears in `requirements.txt`, delete it; otherwise leave the file alone. Confirm there is no `templates/` folder used by the application.
</details>

<details>
<summary>
Test every application page and verify that all HTML is generated correctly.
Confirm that no Jinja2 dependency remains.
</summary>

---

Run the server from the project root and visit each page:

- `/` returns 200 with the layout and home content.
- `/about` returns 200 with the same frame and About content.
- `/users` returns 200 and a row per database record.
- `/users/new` returns 200 with the htpy-generated form.
- `/users/<id>/edit` returns 200 for an existing id and a 404 page for a missing one.

Then exercise the write paths:

1. Add a user through the form. Expected: 303 redirect, the new row listed, and the same row in SQLite.
2. Edit that user. Expected: the edit form is pre-filled, saving redirects, and the list shows the new values.
3. Delete the user. Expected: the row disappears from both the page and SQLite.

For each page, open View Source and confirm it begins with the document shell and contains the expected landmarks. A page that starts with a bare `<h1>` or `<ul>` was returned as a fragment by mistake. Each page should also show a 200 in the terminal log; a 500 means an exception, whose traceback is in the terminal.

**Confirm no Jinja2 dependency:**

```bash
grep -ri jinja requirements.txt app 2>/dev/null
```

Expected: no output. Also check for template files:

```bash
find app -name "*.j2" -o -name "*.jinja*"
```

Expected: no application template files. `python -m pip show jinja2` may report an installation because another tool on the machine uses it; that does not mean our project depends on it. The project dependency list and the absence of imports are what matter.

Common failures: a 500 after the move usually means a missing import in `app/pages.py`; a 404 means a route still calls an old function name or a path changed during the move; a 422 on the registration form means its input `name` values no longer match `UserCreate`; a page with literal tags visible means a string was returned without rendering.

Success: every page works after the reorganization and no Jinja2 dependency or template file exists.
</details>

## Phase 7: Introducing Chota

**Objective:** Give the application a consistent appearance without a complicated CSS framework.

### Section 60: What is Chota?

<details>
<summary>
Introduce Chota as a lightweight CSS framework.
Explain how a CSS framework provides predefined styles for common webpage elements.
Compare Chota with writing all CSS ourselves and explain why we are choosing it instead of Tailwind.
</summary>

---

**Chota** is a small CSS framework: one stylesheet of a few kilobytes that supplies sensible default styling for ordinary HTML. It styles headings, paragraphs, links, tables and form controls, and adds classes for buttons, cards, navigation, grids and a few utilities.

A **CSS framework** is a pre-written collection of CSS rules with a naming convention. The browser loads the framework's stylesheet, then matches its rules against our HTML. An `<h1>` gets a typographic scale without a class. A `<button>` gets padding, a border, rounded corners and hover behaviour. A `div` with `class="row"` becomes part of a flexible grid.

Writing all CSS ourselves is certainly possible, and it gives complete control. It also means making every decision repeatedly: spacing scales, form borders, focus states, responsive breakpoints, table alignment. Larger projects end up inventing a framework anyway, often less consistently. Chota provides a reasonable starting point, and our own CSS can override the parts we care about.

**Why Chota rather than Tailwind?** Tailwind is utility-first: a page is styled with many small classes such as `flex`, `p-4` and `text-lg`, and it normally needs a build step that scans files and generates CSS. It is powerful, but it adds a toolchain and a large vocabulary to learn. Chota uses ordinary element semantics plus a handful of readable classes, needs no build tools, and is small enough to understand. For a beginner project, that is the right amount of framework.

Analogy: Chota is a set of well-made ready-to-wear clothes. Custom CSS is sewing from scratch. Tailwind is a box of fabric strips and a sewing machine — flexible, but you must learn the machine first.
</details>

<details>
<summary>
Add Chota's stylesheet to our application.
Explain how the browser loads CSS from a stylesheet.
</summary>

---

Add one `link` element to the `head` in `app/pages.py`, before the title:

```python
from htpy import link

CHOTA_URL = "https://unpkg.com/chota@latest"


def layout(page_title, content):
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            title[page_title],
        ],
        body[ ... ],
    ]
```

Because every page uses `layout`, every page now loads the stylesheet. The `[ ... ]` body is unchanged from the previous section.

How the browser loads CSS:

1. The browser parses the HTML from top to bottom.
2. When it reaches the `<link rel="stylesheet">` element, it sends a separate HTTP GET to the URL in `href`.
3. The response is CSS, and the browser parses its rules.
4. The browser applies those rules to elements as it renders the page. Rules that match an element's tag or class take effect; more specific rules win.
5. The stylesheet is cached, so later pages that link the same URL do not necessarily fetch it again.

This is why a stylesheet belongs in `head`: the browser knows about the styles before it paints the body. Stylesheet loading can delay the first paint, which is why frameworks are kept small.

Check the Network tab after reloading. There should be a request to `unpkg.com` returning status 200 and a CSS content type. If the machine cannot reach that host, download the same file into the project and link to the local copy instead; the browser treats both the same. No build step or package manager is involved.
</details>

<details>
<summary>
Display a basic page and verify that Chota's styles are being applied.
Explain how to identify a missing stylesheet.
</summary>

---

Open any application page, such as `/` or `/about`, and reload it.

Expected signs that Chota is active:

- Text uses a clean sans-serif system font with comfortable line spacing, not the browser's default serif.
- Headings have consistent sizes and margins.
- Links use Chota's accent colour.
- Buttons and form inputs have padding, borders and rounded corners rather than the browser's raw controls.

To confirm with the developer tools:

1. Right-click a heading and choose **Inspect**.
2. In the **Styles** pane, look for rules coming from the Chota stylesheet; the source name appears at the right of each rule.
3. In the **Network** tab, filter by CSS and reload. The Chota request should show status 200.

If Chota is missing, the page still works but looks unstyled: serif text, default blue underlined links, cramped buttons, no consistent spacing. Diagnose in this order:

- **Network tab:** is there a request for the Chota URL? A red entry, a 404, or a blocked request means it was not fetched. Check the URL for a typo and the machine's network access.
- **Elements tab:** is the `<link rel="stylesheet">` inside `<head>`? A link placed in the body may still work in some browsers but is invalid and unreliable.
- **Sources/Styles:** does the stylesheet appear? If it loaded but is empty, the URL returned something other than CSS.
- **Cached copy:** a hard reload (Ctrl+Shift+R or Cmd+Shift+R) rules out a stale cached stylesheet.
- **Relative URL:** a local path beginning with `static/` may resolve against the current page's path; use a leading slash or a full URL.

Success: the page shows the styled typography and controls, and the Network tab confirms the stylesheet returned 200.
</details>

### Section 61: Basic Chota styling

<details>
<summary>
Explain how Chota styles common HTML elements.
Introduce its basic typography, spacing and button styles.
</summary>

---

Chota works mostly by styling element names directly. When the browser matches an `<h1>`, `<p>` or `<table>`, Chota's rules apply without a class being written.

**Typography.** Chota sets a system font stack, a readable base size and a line height of roughly 1.5. It gives `h1` through `h6` a descending scale of sizes and weights, gives paragraphs sensible top and bottom margins, and styles links, `small`, `code` and `pre`. Because these are element rules, consistent type appears on every page automatically.

**Spacing.** Headings and paragraphs receive consistent vertical margins, so text has a regular rhythm instead of touching. The `.container` class centres content and limits its width on large screens, which keeps lines from becoming uncomfortably long. Form groups and table cells get their own padding where Chota defines them.

**Buttons.** Chota styles elements with the `button` class: padding, a border or background, rounded corners, hover and focus states. Variants sit beside it:

```html
<button class="button">Default</button>
<button class="button primary">Primary</button>
<button class="button secondary">Secondary</button>
<button class="button error">Danger</button>
```

The variation classes change colour and emphasis, not behaviour. A `button` in a form still submits; an `a` with the `button` class still navigates.

This is the value of a framework: the common elements already agree on size, spacing and colour. Our job is to use semantic elements and add a class when we want a specific treatment. Overriding should be occasional and intentional.

Analogy: Chota is a house style guide. It decides the heading sizes and the letter spacing before anyone writes an individual document.
</details>

<details>
<summary>
Style our homepage using Chota.
Apply basic styling to headings, paragraphs, links and buttons.
</summary>

---

First add `div` to the htpy imports in `app/pages.py`, then give the layout a `.container` so page content is centred and has a readable width:

```python
main[div(class_="container")[content]]
```

Then make the home page use Chota's element styles and a few classes:

```python
from htpy import a, button, h2, p


def home_page():
    return layout("Home", [
        h2["Welcome"],
        p[
            "Webonomicon is a small application for learning how a "
            "database-backed web application works."
        ],
        p[
            a(href="/users", class_="button primary")["View users"],
        ],
        p[
            "New here? ",
            a(href="/users/new")["Add a user"],
            ".",
        ],
        button(type="button", class_="button secondary")["Example button"],
    ])
```

What each part demonstrates:

- **Headings and paragraphs** need no classes. Chota's element rules give them the correct size, weight, spacing and font.
- **The plain link** is styled by Chota's `a` rules. It looks like a link and behaves like one.
- **The `View users` link** has `class="button primary"`. The `.button` class supplies button appearance; `.primary` supplies the accent colour. It is still an anchor, so it navigates.
- **The standalone button** shows the `.button secondary` style. It has `type="button"` and no route attached yet, so clicking it does nothing; it is here to show the variation.
- **The container** keeps the text from stretching across a very wide monitor.

Keep the HTML generation in htpy. The only changes are a wrapper `div` and class attributes; the structure and content are still Python functions. Existing pages that call `layout` get the container automatically.
</details>

<details>
<summary>
Compare the page before and after Chota is applied.
Verify that the styles load without additional build tools.
</summary>

---

A controlled comparison is easy:

1. Open `/` with Chota linked as in the previous section. Note the sans-serif text, comfortable line spacing, centred container, and the blue primary button.
2. In the Elements panel, find the `<link rel="stylesheet">` in `<head>` and temporarily disable it with the checkbox beside the rule or by deleting the `href` in the live DOM.
3. The page immediately reverts to browser defaults: serif text, cramped headings, plain underlined links, an unstyled button.
4. Re-enable or reload to restore Chota.

The difference should be visible without changing any Python. That is the point: the markup is the same; only the stylesheet changed its appearance.

**Verify there is no build step:**

- The project contains no `package.json`, no `node_modules` and no `tailwind.config` file.
- View Source shows a single `<link rel="stylesheet">` pointing at a URL. There is no generated bundle, manifest or hashed asset name.
- The Network tab shows the CSS fetched directly by the browser.
- Editing a Python page and reloading changes the HTML; editing an HTML class changes the styling. No compile command is run between those steps.

If styles seem unchanged after removing the link, you may be looking at a cached page; do a hard reload. If the styled version never appears, check the link URL, its `rel` attribute and the Network status as described in the previous section.

Success: the before-and-after difference is obvious, and the only mechanism producing it is one stylesheet link with no build tools.
</details>

### Section 62: Buttons and links

<details>
<summary>
Explain how buttons and links differ.
Introduce Chota's button styling and common button variations.
</summary>

---

A **link** (`<a href="...">`) means "go to this address". A **button** (`<button>`) means "perform this action here". The visual appearance can be made identical, but the meaning and behaviour differ:

- A link is followed with the mouse or Enter, can be opened in a new tab, can be copied and bookmarked, and appears in the browser's status bar with its destination.
- A button submits a form or runs an action. It does not have a destination. Pressing Enter on a focused button activates it, while Space also activates a button but not a link.

Choose by behaviour, not appearance:

- Navigating to another page, a user record or a dashboard: use a link.
- Saving, deleting, submitting a form or toggling something in place: use a button.
- A delete action should never be a link, because following a link is expected to be safe and repeatable. A GET request that changes data can be triggered by a crawler or a refresh.

Chota styles both through the `button` class:

```html
<a class="button primary" href="/users">View users</a>
<button class="button primary" type="submit">Save</button>
```

Common variations are `primary` for the main action, `secondary` for supporting actions, `error` for destructive actions, `outline` for a lighter treatment and `clear` for a text-like button. Add the variation beside `button`, separated by a space.

Inside a form, set `type="submit"` explicitly for the button that sends it and `type="button"` for buttons that do something else. Without a type, a button inside a form defaults to submit.

Analogy: a link is a sign pointing down a corridor; a button is a switch on the wall. Making the switch look like a sign does not change what pressing it does.
</details>

<details>
<summary>
Create a small button library using HTML generated by htpy and classes provided by Chota.
</summary>

---

Add two functions to `app/components.py`:

```python
from htpy import a, button

BUTTON_KINDS = {"primary", "secondary", "error", "outline", "clear"}


def _button_class(kind):
    if kind and kind not in BUTTON_KINDS:
        raise ValueError(f"Unknown button kind: {kind}")
    return "button" if not kind else f"button {kind}"


def action_button(text, kind="", button_type="button", disabled=False):
    return button(
        type=button_type,
        class_=_button_class(kind),
        disabled=disabled,
    )[text]


def link_button(text, href, kind="secondary"):
    return a(
        href=href,
        class_=_button_class(kind),
    )[text]
```

How the library works:

- `_button_class` builds the class string. Restricting `kind` to a known set catches a typo such as `primery` immediately instead of producing a silently unstyled button.
- `action_button` produces a `<button>`. The default `type="button"` is safe: it will not submit a form unless the caller explicitly asks for `button_type="submit"`. `disabled=False` is omitted by htpy; passing `True` renders the attribute.
- `link_button` produces an `<a>` with the same visual classes. It still navigates, which is the correct behaviour for a link.
- The visible text is a child and is escaped by htpy.

These two functions replace `button_component` from Section 55. Update the pages that used it: call `action_button` for controls that perform an action and `link_button` for controls that navigate. Remove the old function once no page imports it.

Example use:

```python
components.link_button("View users", "/users", "primary")
components.action_button("Save", "primary", "submit")
components.action_button("Delete", "error", "submit")
components.action_button("Not available", "secondary", "button", disabled=True)
```

The library controls appearance; the element type and form context control behaviour.
</details>

<details>
<summary>
Display the buttons and verify their appearance, text and behaviour.
</summary>

---

Add a page that shows every variation and a form that uses a submit button:

```python
from htpy import form, h2

from app import components


def buttons_page():
    return layout("Buttons", [
        h2["Buttons"],
        components.link_button("View users", "/users", "primary"),
        components.action_button("Do nothing", "secondary", "button"),
        components.action_button("Delete example", "error", "button"),
        components.action_button("Outline example", "outline", "button"),
        components.action_button("Clear example", "clear", "button"),
        components.action_button("Disabled example", "secondary", "button", True),
        form(method="post", action="/users")[
            components.field("name", "Name"),
            components.field("email", "Email", "email"),
            components.action_button("Add user", "primary", "submit"),
        ],
    ])
```

Expected appearance: the primary button uses the accent colour; secondary is muted; error is red or similarly alarming; outline has a border with a transparent background; clear looks like plain text; the disabled button is visibly dimmed. Every label should match the text passed in.

Expected behaviour:

- **View users** navigates to `/users`.
- **Do nothing** and the other `type="button"` examples do nothing when clicked.
- **Add user** submits the form, producing the same POST as the earlier registration form.
- The **disabled** button cannot be clicked and is skipped by keyboard focus.

Inspect the source and confirm each is the right element: navigation examples are `<a href=...>`; action examples are `<button type=...>`. Check that each has `class="button ..."` and that the disabled one has the bare `disabled` attribute.

Common problems:

- **Unstyled buttons** mean the `button` class is missing or misspelled.
- **A button submits unexpectedly** means `type` defaulted to submit; pass `type="button"`.
- **A link is not keyboard-focusable** means it has no `href`.
- **A variation has no effect** means the class was placed without the base `button` class.

Success: every variation is visually distinct, labels are correct, links navigate, submit buttons submit, and other buttons do nothing.
</details>

### Section 63: Styling forms

<details>
<summary>
Explain form styling and why consistent labels, inputs and buttons matter.
Introduce Chota's form-related styles.
</summary>

---

Forms are where users do the most error-prone work. Consistent styling is not decoration; it helps people understand what to enter and notice when something is wrong.

- **Labels** should sit close to their fields, with a consistent relationship. A label above the input is easy to scan and works at narrow widths.
- **Inputs** should have a visible boundary, comfortable padding and a clear focus state, so the active field is obvious.
- **Spacing** should group each label with its input and separate one field from the next. Cramped forms cause people to fill the wrong box.
- **Buttons** should stand out as the action and have a target large enough to tap.
- **Error messages** need space and must not rely on colour alone.

Chota styles the form controls themselves: `input`, `textarea` and `select` get padding, borders, rounded corners, a consistent font and a visible focus style. Labels inherit the normal typography. The `.form-group` class supplies vertical spacing around a label-and-field pair. `button` plus `button primary` styles the submit control we already use.

What Chota does not do is create the relationship between a label and its input. We still write `label(for_="email")` and `input(id="email", name="email")`. Styling makes the form pleasant; correct markup makes it usable with a keyboard and a screen reader.

Analogy: a paper form with aligned boxes and printed labels. The printing does not collect the data, but poor alignment causes mistakes.

Keep the forms built in htpy: semantic elements, labels and names in Python, Chota classes added through attributes.
</details>

<details>
<summary>
Style our registration and contact forms using Chota.
Keep the HTML generation in htpy.
</summary>

---

First update the shared field component in `app/components.py` to use Chota's form group wrapper:

```python
def field(name, label_text, input_type="text", value=""):
    return div(class_="form-group")[
        label(for_=name)[label_text],
        input(type=input_type, id=name, name=name, value=value, required=True),
    ]
```

The registration form then becomes:

```python
def registration_form():
    return form(method="post", action="/users")[
        components.field("name", "Name"),
        components.field("email", "Email", "email"),
        components.action_button("Add user", "primary", "submit"),
    ]
```

Add a contact form in `app/pages.py`:

```python
from htpy import div, form, h2, label, option, p, select, textarea


def contact_form():
    return form(method="post", action="/contact")[
        components.field("name", "Your name"),
        components.field("email", "Email", "email"),
        div(class_="form-group")[
            label(for_="subject")["Subject"],
            select(id="subject", name="subject")[
                option(value="question")["Question"],
                option(value="problem")["Report a problem"],
                option(value="other")["Other"],
            ],
        ],
        div(class_="form-group")[
            label(for_="message")["Message"],
            textarea(id="message", name="message", rows="5", required=True),
        ],
        components.action_button("Send message", "primary", "submit"),
    ]


def contact_page():
    return layout("Contact", [h2["Contact"], contact_form()])


def contact_received(name, subject):
    return layout("Message received", [
        h2["Thank you"],
        p[f"Thanks, {name}. We received your message about {subject}."],
    ])
```

Add the routes in `app/main.py`:

```python
from typing import Annotated
from fastapi import Form


@app.get("/contact")
def contact_page():
    return HTMLResponse(str(pages.contact_page()))


@app.post("/contact")
def contact_submitted(
    name: Annotated[str, Form()],
    email: Annotated[str, Form()],
    subject: Annotated[str, Form()],
    message: Annotated[str, Form()],
):
    return HTMLResponse(str(pages.contact_received(name, subject)))
```

No email is sent; the POST simply acknowledges the submission. Every form element is still generated by htpy; Chota supplies only classes.
</details>

<details>
<summary>
Test the forms at desktop and mobile widths.
Verify that labels and inputs remain readable.
</summary>

---

Test both `/users/new` and `/contact` at several widths.

1. Open the form in a desktop browser at full width, around 1280 pixels.
2. Open **Developer tools → Toggle device toolbar** (Ctrl+Shift+M / Cmd+Shift+M).
3. Test at 768 pixels (tablet) and 375 pixels (phone). Also try 320 pixels, a narrow phone.
4. At each width, check the following.

Expected results:

- Each label sits directly above its field and clearly belongs to it.
- Inputs fill the available width without crossing the container edge.
- There is no horizontal scrollbar. In the console, `document.documentElement.scrollWidth <= window.innerWidth` should be true.
- Text is at least 16 pixels, so it is readable without zooming and iOS does not zoom the page when a field receives focus.
- The submit button is fully visible and easy to tap.
- Long values do not break the layout; text wraps or scrolls inside the field.

Also test with the keyboard: Tab moves through the fields in visual order, a clear focus ring appears, and clicking a label focuses its field.

Common problems and fixes:

- **The form is wider than the screen** usually means a fixed pixel width on a field or container. Remove it and let the container control width.
- **Fields touch each other** means the `.form-group` wrapper is missing or duplicated.
- **Labels sit beside fields and wrap awkwardly** means a grid or inline layout is fighting the narrow width; let labels stack.
- **Typing on a phone zooms the page** means the input font size is below 16 pixels; set it to 1rem.
- **The button is cut off** means the form overflows; check padding and fixed widths.

Success: both forms remain readable, complete and usable at every tested width, with no page-level horizontal scrolling.
</details>

### Section 64: Layout and grid

<details>
<summary>
Explain webpage layout and grid systems.
Introduce Chota's layout utilities and responsive grid features.
</summary>

---

**Layout** is the arrangement of the page's regions: header, navigation, main content, optional sidebar, footer. **A grid system** gives those regions a shared structure: a fixed number of columns, consistent gutters and rules for how widths adapt.

Chota's grid uses a 12-column idea:

- **`.container`** centres the content and limits its maximum width, so lines of text do not stretch across a wide monitor.
- **`.row`** creates a horizontal flex container for columns.
- **`.col`** takes an equal share of the remaining space.
- **`.col-1` through `.col-12`** set proportional widths. `.col-3` is one quarter, `.col-9` is three quarters, and `3 + 9 = 12`.
- **`.is-full-width`** lets an element fill its container when needed.

Responsive behaviour comes from flexible widths and wrapping rather than fixed pixel positions. On a wide screen, a 3-column sidebar and a 9-column content area sit side by side. On a narrow screen, the available width is too small for that arrangement, so the columns need to stack or shrink. Chota's grid and its small-screen rules handle much of this; where they do not, a short media query in our own CSS completes the job.

Using a grid rather than absolute positions has practical benefits: pages stay aligned, changes in one region do not push others out of place, and the same markup adapts across screen sizes.

Analogy: a bookshelf with twelve equal slots. Each region claims a number of slots. A narrow shelf cannot fit the same arrangement, so the books are rearranged into fewer columns.

The rule of thumb: group content in rows, give each child a column width, and make the widths add to twelve.
</details>

<details>
<summary>
Create a basic application layout with a header, navigation and content area using Chota.
</summary>

---

Add `aside`, `div` and `section` to the htpy imports in `app/pages.py`, then update `layout` to use Chota's container and grid classes:

```python
def layout(page_title, content):
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            title[page_title],
        ],
        body[
            header[
                div(class_="container")[
                    h1["Webonomicon"],
                    nav(class_="nav")[
                        a(href="/")["Home"],
                        a(href="/dashboard")["Dashboard"],
                        a(href="/users")["Records"],
                    ],
                ],
            ],
            main[
                div(class_="container")[
                    div(class_="row")[
                        aside(class_="col-3")[
                            p["Sidebar"],
                        ],
                        section(class_="col-9")[
                            content,
                        ],
                    ],
                ],
            ],
            footer[
                div(class_="container")[
                    p["A learning application."],
                ],
            ],
        ],
    ]
```

How the structure works:

- The header, main and footer each contain their own `.container`, so all three regions share the same centred width.
- `nav class="nav"` applies Chota's navigation styling; the links remain ordinary anchors.
- Inside `main`, `.row` creates the horizontal layout. The `aside` claims 3 columns and the `section` claims 9, which together fill the 12-column row.
- The `content` supplied by each page sits in the 9-column section, so page-specific markup does not need to know about the sidebar.
- The `aside` and `section` elements are semantic containers; Chota supplies their widths through classes.

The page content is still built by htpy. Only class attributes were added. Existing pages that call `layout` inherit the new grid immediately.
</details>

<details>
<summary>
View the layout at several screen widths.
Verify that it remains readable and does not overflow.
</summary>

---

Open a page that uses the layout and test it with the browser's responsive mode.

1. Open **Developer tools → Toggle device toolbar**.
2. Test at about 1280 pixels, 768 pixels and 375 pixels wide.
3. At each width, check the following.

Expected results:

- The header, main content and footer stay aligned to the same centred column.
- On a wide screen, the sidebar and content sit side by side with a visible gutter.
- On a phone, the page remains readable: text does not run off the edge, and the sidebar and content stack or become narrow enough to read without zooming.
- There is no horizontal scrollbar. Confirm in the console:

```javascript
document.documentElement.scrollWidth <= window.innerWidth
```

The result should be `true` at every width.

- Long words and links wrap rather than escape the container.

If the columns stay side by side on a phone and become cramped, add a small rule to the project's CSS after Chota loads:

```css
@media (max-width: 600px) {
    .col-3, .col-9 {
        flex-basis: 100%;
        max-width: 100%;
    }
}
```

Common causes of overflow:

- Column widths adding to more than 12, so a row wraps unexpectedly.
- A child without a `col` class taking its content width.
- Fixed pixel widths on images, inputs or tables.
- A long unbroken string, such as a URL, with no wrapping.
- A missing `.container`, letting content touch the viewport edges.

Success: the layout stays aligned and readable at every tested width, with no horizontal scrolling.
</details>

### Section 65: Navigation

<details>
<summary>
Explain what application navigation is.
Describe how users move between different pages.
Explain the difference between navigation links and action buttons.
</summary>

---

**Application navigation** is the set of controls that lets a user move between the application's main areas: the homepage, dashboard, records and so on. Good navigation has consistent placement, predictable labels and a visible indication of where the user currently is.

Users move between pages by activating an anchor whose `href` names a route. The browser sends a GET request, FastAPI matches the path and returns a new document. The browser replaces the page and updates the address bar and history. The Back button therefore works, and any page can be bookmarked or linked.

Navigation links and action buttons serve different purposes:

- A **navigation link** goes to a URL. It uses GET, should be safe to repeat, and belongs in a `<nav>` element.
- An **action button** changes state: save, delete, submit a form. It usually POSTs and should not be something a user triggers accidentally by following a link.

The distinction is about meaning, not appearance. A navigation link can be styled with Chota's `button` class and look like a button; it is still a link. An action can be placed beside navigation, but it should remain a button inside a form.

Chota supplies the nav structure through classes: `.nav` on the container, `.nav-left` and `.nav-right` for grouping, and `.brand` for the application name.

Analogy: a building directory. It tells you which floor holds which office and where you are now. A light switch beside it performs an action; it does not transport you.

Put navigation in the shared layout so every page shows the same choices in the same place.
</details>

<details>
<summary>
Create a simple navigation menu using htpy and Chota.
Include links to the homepage, dashboard and records page.
</summary>

---

Add a navigation component to `app/pages.py`:

```python
def navigation(current=""):
    def nav_link(href, text):
        attrs = {"aria-current": "page"} if href == current else {}
        return a(href=href, **attrs)[text]

    return nav(class_="nav")[
        div(class_="nav-left")[
            a(class_="brand", href="/")["Webonomicon"],
            nav_link("/", "Home"),
            nav_link("/dashboard", "Dashboard"),
            nav_link("/users", "Records"),
        ],
        div(class_="nav-right")[
            a(href="/users/new", class_="button primary")["Add user"],
        ],
    ]
```

Then replace the plain `nav` in `layout` with `navigation(current)` and accept the current path:

```python
def layout(page_title, content, current=""):
    return html[
        head[ ... ],
        body[
            header[
                div(class_="container")[
                    h1["Webonomicon"],
                    navigation(current),
                ],
            ],
            main[ ... ],
            footer[ ... ],
        ],
    ]
```

A route passes its own path when it builds the page:

```python
def dashboard_page():
    return layout("Dashboard", [
        h2["Dashboard"],
        p["Your summary will appear here."],
    ], current="/dashboard")
```

Add the route in `app/main.py` if you do not already have one:

```python
@app.get("/dashboard")
def dashboard():
    return HTMLResponse(str(pages.dashboard_page()))
```

The nav uses Chota's `.nav`, `.nav-left`, `.nav-right` and `.brand` classes. `aria-current="page"` marks the current link for assistive technology; `**attrs` passes that hyphenated attribute name through htpy. The **Add user** link is styled as a button but remains an anchor, because it navigates.
</details>

<details>
<summary>
Click every navigation link and verify that the correct page opens.
</summary>

---

Start from any page and click each navigation item in turn. Expected results:

- **Webonomicon** (the brand) opens `/` and shows the home page.
- **Home** opens `/` and shows the home page.
- **Dashboard** opens `/dashboard` and shows the Dashboard heading and summary text.
- **Records** opens `/users` and lists the records.
- **Add user** opens `/users/new` and shows the registration form.
- The browser **Back** button returns to the previous page each time; navigation is real page navigation, not a dead end.

For each click, check the address bar and the terminal log. The URL should match the link's `href`, and the log should show `GET <path> 200`. The page's heading should match the link label. When you are on a page that has a matching link, inspect that link and confirm it has `aria-current="page"`; the other links should not.

Common problems:

- **404 Not Found** means the route does not exist or the `href` is misspelled. Compare the link with the route decorator.
- **The right page but the wrong heading** means the route returns a page function for a different area.
- **Nothing happens** means the element is a button without a handler or an anchor without an `href`.
- **A link opens in the same tab when you wanted a new one** is normal; use Ctrl+click or Cmd+click, which works because these are real links.
- **No current-page marker** means the route did not pass `current` to `layout`.

Success: all five destinations open the intended page with status 200, the Back button works, and the current page is identified.
</details>

### Section 66: Tables

<details>
<summary>
Explain HTML tables and when they are useful.
Introduce table headings, rows and cells.
</summary>

---

An HTML table presents data that has both rows and columns, where each row describes one item and each column describes one property of that item. A list of users is a good fit: one row per user, with columns for id, name, email and created date.

Tables are useful when:

- Records share several fields and readers need to compare them across rows.
- The position of a value matters: the email column should line up for every user.
- The data has a natural row-and-column structure, such as a schedule, a price list or an inventory.

Tables are not for page layout. Using table cells to position a header, sidebar and footer produces fragile markup and meaningless semantics; CSS layout is the right tool for that.

The parts of a data table:

- **`table`** is the container.
- **`caption`** describes the table. It is announced by assistive technology and helps everyone.
- **`thead`** holds the heading row. Each heading is a **`th`** cell.
- **`tbody`** holds the data rows. Each row is a **`tr`**; each data cell is a **`td`**.
- **`scope="col"`** on a heading says that the heading describes its column. `scope="row"` does the same for a row heading.

```html
<table>
  <caption>Users</caption>
  <thead>
    <tr><th scope="col">ID</th><th scope="col">Name</th></tr>
  </thead>
  <tbody>
    <tr><td>1</td><td>Ada Lovelace</td></tr>
  </tbody>
</table>
```

Analogy: a spreadsheet. Labels at the top and side give each cell meaning; without them, a grid of numbers is hard to interpret.

Semantic table markup also helps screen readers associate each data cell with its heading, and it lets people copy the table into a spreadsheet without losing its structure.
</details>

<details>
<summary>
Improve the appearance of our user table using Chota.
Keep the table generated by htpy.
</summary>

---

Update `users_table` in `app/pages.py` to use Chota's table classes and a scrolling wrapper:

```python
from htpy import caption, div, table, tbody, td, th, thead, tr


def users_table(rows):
    return div(class_="table-wrapper")[
        table(class_="striped hover")[
            caption["Users"],
            thead[
                tr[
                    th(scope="col")["ID"],
                    th(scope="col")["Name"],
                    th(scope="col")["Email"],
                    th(scope="col")["Created"],
                ]
            ],
            tbody[
                [
                    tr[
                        td[str(row["id"])],
                        td[row["name"]],
                        td[row["email"]],
                        td[str(row["created"])],
                    ]
                    for row in rows
                ]
            ],
        ]
    ]
```

What changed:

- **`class_="striped hover"`** asks Chota to alternate row backgrounds and highlight the row under the pointer. The data, headings and structure are unchanged.
- **`caption["Users"]`** labels the table for readers and assistive technology.
- **`scope="col"`** marks the headings as column headings, so each cell can be associated with its column.
- **`.table-wrapper`** is not a Chota class. It is our own hook for horizontal scrolling on narrow screens, which Chota does not provide. We will add its CSS in the next step.
- The table is still built entirely by htpy from database rows, and htpy still escapes every value.

The Chota classes improve spacing, borders, header emphasis and row readability. They do not change how the rows are generated. If you prefer no striped rows, remove `striped`; if you want plain rows, remove both classes and keep the rest.

The page function that calls `users_table` does not need to change.
</details>

<details>
<summary>
Verify that table headings and records are aligned and readable at different screen widths.
</summary>

---

Open `/users` and test the table at desktop and mobile widths.

**At a desktop width (around 1280 pixels):**

- Each heading sits above its column; IDs, names, emails and created values line up vertically.
- The caption is visible and describes the table.
- Headings are visually distinct from data cells.
- Alternating row backgrounds and the hover highlight work.
- Every value is readable without zooming.

**At a phone width (375 pixels):**

- The table may be wider than the screen, but it should scroll sideways inside its wrapper rather than forcing the whole page to scroll.
- Check the page does not overflow:

```javascript
document.documentElement.scrollWidth <= window.innerWidth
```

The result should be `true`.

- Inside the wrapper, `scrollWidth > clientWidth` is acceptable; that is the sideways scroll working as intended.
- No column is squeezed until its text wraps one character per line.

Add this rule to the project's CSS file if the table is clipped or pushes the page wide:

```css
.table-wrapper {
    overflow-x: auto;
}

.table-wrapper table {
    min-width: 40rem;
}
```

The first rule makes the wrapper scroll. The second gives the table enough room to keep columns readable instead of compressing them.

Common problems:

- **Headings and cells are misaligned** means a row has the wrong number of cells or a `colspan` is missing or wrong.
- **No header row** means the `thead` was omitted, so screen readers cannot associate cells with headings.
- **The whole page scrolls sideways** means the wrapper is missing or has no `overflow-x`.
- **Long emails break the layout** means they need the table's minimum width or word wrapping.
- **Striping or hover does nothing** means the class name is misspelled or the Chota stylesheet did not load.

Success: headings align with their cells, every record is readable at both widths, and only the table wrapper scrolls on a phone.
</details>

### Section 67: Notifications and messages

<details>
<summary>
Explain how applications communicate success, warnings and errors to users.
Introduce the idea of notification messages.
</summary>

---

An application must tell people what happened after they act. Silence makes them repeat the action; a raw error page makes them guess. A **notification message** is a short, visible statement attached to the page:

- **Success:** the action completed. "User added." or "Changes saved."
- **Warning:** the action will proceed but has consequences. "Deleting this user cannot be undone."
- **Error:** the action failed and needs attention. "That email is already registered."
- **Information:** neutral context. "No users have been added yet."

Good notifications share four properties:

1. **They say what happened**, not just show a colour. The word "Error" or "Saved" carries the meaning even if colours are indistinguishable.
2. **They are close to the cause.** A field error belongs beside the field; a page-level result belongs at the top of the main content.
3. **They say what to do next.** "Try another email address" is more useful than "Conflict".
4. **They are brief and plain.** Avoid status codes, stack traces and internal names.

Because our pages are rendered on the server, a notification is part of the HTML response. After a POST, the redirect leads to a page that can include a message; an error response can show the form again with the problem explained above it. No client-side mechanism is required for the message to appear and be readable.

Colour and icons help scanning, but they must supplement the words, not replace them. Set the right role: `role="status"` for a polite update such as success, and `role="alert"` for an error that needs immediate attention.

Analogy: a traffic light with words underneath. The colour helps at a glance; the words make it usable by everyone.
</details>

<details>
<summary>
Create reusable notification components using htpy and Chota styles.
</summary>

---

Replace the earlier notification function in `app/components.py` with this version:

```python
from htpy import div, p, strong

NOTIFICATION_LABELS = {
    "success": "Success",
    "warning": "Warning",
    "error": "Error",
    "info": "Note",
}


def notification(message, level="info"):
    label = NOTIFICATION_LABELS.get(level, "Note")
    role = "alert" if level == "error" else "status"
    return div(class_=f"notification {level} card", role=role)[
        p[strong[f"{label}: "], message],
    ]
```

How it uses htpy and Chota:

- **htpy** builds the `div`, `p` and `strong` elements. The message is a text child and is escaped automatically, so a user-supplied value cannot inject markup.
- **Chota's `.card` class** supplies the surface: padding, background, border radius and a subtle edge. The component uses Chota for the common shell instead of reproducing those rules.
- **The level class** (`success`, `warning`, `error`, `info`) is our own hook for a coloured left border.
- **The label word** comes from a fixed dictionary, so it is never user input. The level also chooses `role="alert"` for errors and `role="status"` for everything else.

Add these rules to the project's stylesheet:

```css
.notification { border-left: 4px solid var(--color-primary, #14854f); }
.notification.success { border-color: var(--color-success, #0e9f6e); }
.notification.warning { border-color: var(--color-warning, #f0ad4e); }
.notification.error { border-color: var(--color-error, #d43934); }
.notification.info { border-color: var(--color-primary, #14854f); }
```

The `var(... , fallback)` form uses Chota's colour variables when they exist and falls back to a readable colour if a name differs. The result is one function that produces consistent, accessible notifications anywhere in the application.
</details>

<details>
<summary>
Display examples of success, warning and error notifications.
Verify that each is understandable and visually distinguishable.
</summary>

---

Add a page that shows all four levels:

```python
def notifications_page():
    return layout("Notifications", [
        h2["Notifications"],
        components.notification("The user was added successfully.", "success"),
        components.notification("Deleting this user cannot be undone.", "warning"),
        components.notification("That email is already registered.", "error"),
        components.notification("No users have been added yet.", "info"),
    ])
```

Register it as `/notifications` in `app/main.py` and open it.

Verify each of the following:

- Every message begins with a clear label: **Success**, **Warning**, **Error** or **Note**.
- The four levels are distinguishable by their border colour, not only by the label.
- The message text is readable against the card background, with strong contrast.
- The error is visibly different from success and warning, and its wording explains the problem.
- In the Accessibility pane, the error has the role `alert`; the others have `status`.

Do not rely on colour alone. Use the browser's rendering tools to emulate colour-vision deficiencies, or view the page in grayscale. The labels and wording should still make each level obvious.

Common problems:

- **Notifications look identical** means the level class is missing from the class string, or the CSS rules are not loaded.
- **The left border has no colour** means the custom CSS was not added, or a Chota variable has a different name; the fallback should still show a colour.
- **The message text is red-on-red or otherwise unreadable** means custom colours overrode Chota's contrast; remove the override and use the border for the semantic signal.
- **An error is announced like a status update** means the `role` logic is reversed or hard-coded.
- **The message reads "Error: 500"** gives no help; rewrite it in plain language.

Success: all four levels are understandable in words alone, visually distinct, and correctly identified to assistive technology.
</details>

### Section 68: Accessibility and visual clarity

<details>
<summary>
Introduce web accessibility.
Explain why applications should be usable by people with different abilities and assistive technologies.
</summary>

---

**Web accessibility** means designing and building pages so that people with different abilities can perceive, understand and operate them. Abilities vary in ways that are easy to overlook:

- **Vision:** low vision, colour blindness or blindness. People may zoom, use high contrast or listen through a screen reader.
- **Motor:** difficulty using a mouse or precise pointer. People may navigate entirely by keyboard, switch or voice control.
- **Hearing:** captions and text alternatives matter for audio and video.
- **Cognitive:** clear language, consistent layout and predictable behaviour reduce effort for everyone.
- **Temporary and situational limits:** a broken wrist, bright sunlight, a small phone or a noisy train create the same barriers for a short time.

Assistive technology turns the page into another form: a screen reader announces headings, labels, links and table headers; a keyboard moves focus; magnification enlarges regions. These tools can only work with what the markup communicates. A `div` that looks like a button is not announced as a button; an input without a label has no accessible name.

The benefits extend beyond disability. Semantic headings, labelled fields, visible focus and readable contrast help all users, especially on small screens or under pressure. This is often called the curb-cut effect: a ramp built for wheelchairs also helps suitcases, strollers and delivery carts.

Our server-rendered application starts from a strong position because it uses real links, real buttons, labelled inputs and semantic tables. The work now is to preserve those semantics and close the gaps: a skip link, a language declaration, explicit landmark labels and visible keyboard focus.

Accessibility is not a final checkbox; it is a property of the structure we have been building all along.
</details>

<details>
<summary>
Review our forms, buttons, navigation and tables.
Improve labels, contrast, keyboard accessibility and page structure.
</summary>

---

Work through each area and apply these changes.

**Page structure.** Declare the language and add a skip link before the header:

```python
def layout(page_title, content, current=""):
    return html(lang="en")[
        head[ ... ],
        body[
            a(href="#main-content", class_="skip-link")["Skip to main content"],
            header[
                div(class_="container")[
                    h1["Webonomicon"],
                    navigation(current),
                ],
            ],
            main(id="main-content")[
                div(class_="container")[ ... ],
            ],
            footer[ ... ],
        ],
    ]
```

`lang="en"` tells screen readers which language to pronounce. The skip link is the first focusable element; it lets keyboard users jump past the navigation. Keep one `h1` per page and use `h2` for sections.

**Navigation.** Give the nav an accessible name and keep the current-page marker:

```python
nav(class_="nav", **{"aria-label": "Main"})[ ... ]
```

`aria-current="page"` on the current link is already set. Make link text descriptive: **Records**, not **Click here**.

**Forms.** Every input needs a label with a matching `for`/`id`. The `required` attribute announces itself. Add `autocomplete` hints where they help:

```python
input(type="email", id="email", name="email",
      autocomplete="email", required=True)
```

Use `autocomplete="name"` for the name field. Do not use a placeholder as the only label.

**Buttons.** Use real `<button>` elements with visible text. Set `type` explicitly. An icon-only button would need an accessible name, so prefer text.

**Tables.** Keep the `caption` and `scope="col"` headings from Section 66. They let a screen reader announce which column a cell belongs to.

**Contrast and focus.** Check text and background colours with the browser's contrast checker; normal text should meet at least the 4.5:1 guideline. Never remove focus outlines. Add a clear style in the project stylesheet:

```css
:focus-visible {
    outline: 3px solid var(--color-primary, #14854f);
    outline-offset: 2px;
}
```

Notifications should carry their meaning in the label, not only in colour.

These changes improve every user's experience while making the application operable with assistive technology.
</details>

<details>
<summary>
Test navigation using only the keyboard.
Verify that forms have labels and that important controls can receive keyboard focus.
</summary>

---

Put the mouse aside for the whole test. Start by clicking the browser's address bar, then use only Tab, Shift+Tab, Enter and Space.

1. **Skip link.** Press Tab once. Expected: **Skip to main content** becomes visible in the top-left corner with a clear focus outline. Press Enter. Expected: focus moves to the main content, so the next Tab reaches the page's first control rather than the navigation.
2. **Navigation.** Reload and press Tab again. Expected order: skip link, brand, Home, Dashboard, Records, Add user. Each element receives a visible focus ring as you Tab. Press Enter on **Records**; expected: the records page opens.
3. **Reverse direction.** Use Shift+Tab. Expected: focus moves backward through the same elements in reverse order; nothing is skipped or trapping focus.
4. **Buttons.** Focus the **Add user** submit button and press Enter; expected: the form submits. Focus an ordinary button and press Space; expected: it activates, but does not scroll the page.
5. **Forms.** On `/users/new`, Tab through the fields. Expected: focus visits name, email and submit in visual order. Inspect each input in the Accessibility pane; expected: it has a non-empty accessible name matching its label. After the keyboard test, you can click a label with the mouse to confirm that its field receives focus, proving the `for`/`id` link.
6. **Disabled controls.** Expected: a disabled button cannot receive focus and is skipped.
7. **No traps.** Continue tabbing to the end of the page; expected: focus moves to the browser chrome and can re-enter at the start.

Common failures:

- **No focus ring** means CSS removed the outline without replacing it.
- **A control cannot be focused** may be a `div` or `span` used as a button; use a real link or button.
- **Tab order jumps around** means positive `tabindex` values were used; remove them and follow DOM order.
- **An input has no accessible name** means its label is missing or `for` does not match its `id`.
- **The skip link never appears** means it is hidden in a way focus cannot reveal, or it is not the first focusable element.
- **Placeholder used as the label** disappears as soon as typing starts; add a real label.

Success: the whole application can be navigated, read and operated with the keyboard alone, and focus is always visible.
</details>

### Section 69: Consolidate Chota

<details>
<summary>
Review how Chota provides styling and how it works with htpy.
Explain which styling responsibilities belong to Chota and which belong to our own CSS.
</summary>

---

The division of labour is now clear:

- **htpy** decides structure and content. It creates the right elements, nests them correctly, sets attributes such as `href`, `type` and `aria-label`, and escapes values.
- **Chota** decides the baseline appearance. Its stylesheet styles headings, paragraphs, links, form controls, buttons, cards, tables, navigation and the grid.

Chota reaches the page through class attributes that htpy emits. `table(class_="striped")`, `div(class_="container")` and `a(class_="button primary")` are ordinary htpy attributes; Chota supplies the rules behind those names. Neither library knows about the other.

**Chota's responsibilities:**

- Resetting browser defaults and setting base typography and spacing.
- Form control appearance: borders, padding, focus, disabled states.
- Button and card appearance, including colour variations.
- Container width, rows, columns and responsive layout.
- Navigation and table baseline styling.
- Utility classes and colour variables.

**Our CSS's responsibilities:**

- The keyboard skip link, which is application-specific.
- The table's horizontal scroll wrapper, which Chota does not provide.
- Notification border colours that use Chota's colour variables.
- A visible focus ring where the default needs strengthening.
- Small application-specific adjustments, such as an inline delete form.

The rule: use a Chota class when one exists; add our own rule only for what the framework does not cover. Avoid broad overrides of Chota's base styles, because they create surprises on pages you did not test.

Chota is deliberately small. It does not provide a large component library, and its grid is simpler than a full design system's. That is the trade for a stylesheet you can load directly without a build step.

Analogy: Chota is the foundation, walls and paint; our CSS is the trim around one particular door.
</details>

<details>
<summary>
Apply consistent styling to every application page.
Remove unnecessary custom CSS and any unused styling dependencies.
</summary>

---

First make sure every route renders through `layout` and that `layout` links Chota exactly once. Pages that build their own `html` will not receive the shared styles.

Create `app/static/css/app.css` with only the rules the application actually needs:

```css
.skip-link {
    position: absolute;
    left: -9999px;
    top: 0;
    background: #ffffff;
    color: #000000;
    padding: 0.5rem 1rem;
    z-index: 100;
}
.skip-link:focus { left: 0; }

:focus-visible {
    outline: 3px solid var(--color-primary, #14854f);
    outline-offset: 2px;
}

.table-wrapper { overflow-x: auto; }
.table-wrapper table { min-width: 40rem; }

.notification { border-left: 4px solid var(--color-primary, #14854f); }
.notification.success { border-color: var(--color-success, #0e9f6e); }
.notification.warning { border-color: var(--color-warning, #f0ad4e); }
.notification.error { border-color: var(--color-error, #d43934); }

.inline-form { display: inline; }
```

Mount the folder in `app/main.py`:

```python
from fastapi.staticfiles import StaticFiles

app.mount("/static", StaticFiles(directory="app/static"), name="static")
```

Link the stylesheet after Chota in `layout`, so our rules can override the framework where intended:

```python
link(rel="stylesheet", href=CHOTA_URL),
link(rel="stylesheet", href="/static/css/app.css"),
```

Replace inline styling: for example, change the delete form's `style="display:inline"` to `class_="inline-form"`. Remove CSS rules that no page uses, duplicate copies of the notification rules, and any stylesheet link other than these two. Check `requirements.txt` for Python packages the application no longer imports and remove them.

Keep the reasons visible: each rule above exists for a specific gap. If a rule no longer serves a page, delete it rather than leaving it to accumulate.
</details>

<details>
<summary>
Review all pages for consistency.
Verify that no Tailwind dependency or unnecessary frontend build system has been introduced.
</summary>

---

Visit every page: `/`, `/about`, `/dashboard`, `/users`, `/users/new`, `/contact`, the edit page and `/notifications`. At desktop and phone widths, check:

- The same navigation, footer and centred container appear everywhere.
- Headings follow one `h1` and then `h2` order.
- Buttons use consistent Chota classes; primary actions look the same on every page.
- Forms use the same field spacing and submit style.
- Tables use the same wrapper, caption and striped treatment.
- Notifications have the same shape and labelled levels.
- No element still uses an inline `style` attribute for something a class now covers.

**Verify there is no Tailwind or build system:**

```bash
grep -ri "tailwind\|postcss\|autoprefixer" app requirements.txt 2>/dev/null
```

Expected: no output from application code or Python dependencies. The README may mention Tailwind as a comparison; that is only prose.

Check the project tree for build artifacts:

```bash
find . -maxdepth 3 \( -name "package.json" -o -name "node_modules" -o -name "tailwind.config.*" -o -name "postcss.config.*" \)
```

Expected: no results. There should be no compiled or hashed CSS bundle.

Finally, view the source of a page. Expected: two stylesheet links only, one for Chota and one for `app.css`. There is no generated asset manifest and no build step between editing a file and seeing the result.

If you find Tailwind remnants, remove the stylesheet link, the config files and any build scripts; the page is already expressed with Chota classes and should render without them. Classes such as `flex` or `p-4` that came from Tailwind silently do nothing under Chota, so replace them with Chota equivalents or leave the element unstyled.

Success: every page shares one consistent appearance, and styling is delivered by two plain stylesheets with no frontend build system.
</details>

## Phase 8: Introducing HTMX

**Objective:** Make the application interactive using server-generated HTML.

### Section 70: What is HTMX?

<details>
<summary>
Introduce HTMX.
Explain how it allows HTML elements to send requests to the server and update part of a webpage.
Explain how this differs from a normal page reload.
</summary>

---

**HTMX** is a small JavaScript library that lets ordinary HTML elements send requests to the server and put the server's response into part of the current page. You describe the request with HTML attributes; you do not write JavaScript yourself.

A normal link or form submission asks the browser for a complete new page. The browser throws away the current document, sends a request, waits, and renders a whole new document. Scroll position, focus and any temporary interface state can be lost.

HTMX changes the second half of that story. An element such as a button can carry `hx-get="/users/count"`, `hx-target="#user-count"` and `hx-swap="innerHTML"`. When the button is clicked, HTMX sends a GET request to `/users/count`, receives an HTML **fragment** — a small piece of markup, not a whole document — and inserts it inside the element matching `#user-count`. The rest of the page is untouched.

Analogy: a normal page reload is asking the restaurant to rebuild the whole dining room for each order. HTMX is asking the waiter to bring one dish to one table.

The server still decides everything. FastAPI runs the route, queries SQLite and returns HTML generated by htpy. HTMX is only the delivery mechanism. That keeps the application simple: no JSON API and no client-side rendering, just HTML arriving where it is needed.

HTMX matters because most interactions in a database application are small: refresh a count, show a search result, save one row. Sending a whole page for each one is wasteful and interruptive.
</details>

<details>
<summary>
Create a simple HTMX demonstration in our application.
Use a button to request information from FastAPI and display the response.
</summary>

---

We will build a demonstration page with one button. The button asks FastAPI for a message, and HTMX places the reply in a box below it.

For this first demonstration, create a standalone page in `app/pages.py` so the library is loaded only there. The next section moves the script tag into the shared layout.

```python
from htpy import body, button, div, h1, head, html, link, main, meta, p, script, title

HTMX_URL = "https://unpkg.com/htmx.org@2.0.4"


def demo_page():
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            script(src=HTMX_URL, defer=True),
            title["HTMX demo"],
        ],
        body[
            main(class_="container")[
                h1["HTMX demo"],
                button(
                    type="button",
                    class_="button primary",
                    **{
                        "hx-get": "/demo/message",
                        "hx-target": "#demo-output",
                        "hx-swap": "innerHTML",
                    },
                )["Ask the server"],
                div(id="demo-output")[p["Nothing yet."]],
            ]
        ],
    ]
```

`CHOTA_URL` already exists from Section 60. Add the fragment helper and two routes to `app/main.py`:

```python
from datetime import datetime

from fastapi.responses import HTMLResponse
from htpy import p

from app import pages


@app.get("/demo")
def demo():
    return HTMLResponse(str(pages.demo_page()))


@app.get("/demo/message")
def demo_message():
    now = datetime.now().strftime("%H:%M:%S")
    return HTMLResponse(
        str(p("The server replied at " + now + "."))
    )
```

- `hx-get="/demo/message"` tells HTMX to send a GET request to that path when the button is clicked.
- `hx-target="#demo-output"` chooses the element whose content will be replaced. The selector must match an existing `id`.
- `hx-swap="innerHTML"` says to replace the target's contents, leaving the `<div>` itself in place.
- The route returns a `<p>` fragment, not a complete document. `HTMLResponse` sends it as `text/html`.
- `defer=True` lets the browser continue parsing while the script downloads, then runs it after the document is ready.

Why a standalone page? Section 71 adds HTMX to `layout`, and then every page can use it. Building one small page first keeps the moving parts visible.
</details>

<details>
<summary>
Click the button and verify that the requested content appears without a full-page reload.
</summary>

---

Open `http://127.0.0.1:8000/demo` with the server running.

Before clicking, open the browser developer tools, choose the **Network** tab and tick **Preserve log**. Clear the list.

1. Click **Ask the server**.
2. Expected on screen: the sentence **Nothing yet.** is replaced by a sentence such as **The server replied at 14:32:07.** The heading, button and page layout stay in place.
3. In the Network tab, expected: one new request, `GET /demo/message`, status **200**. Its **Response** tab contains a `<p>` fragment, not `<!doctype html>` or `<body>`.
4. Expected: there is no new request for the document itself, the address bar still reads `/demo`, and the page does not flash or jump to the top.
5. In the terminal, expected: `GET /demo/message 200`.

Click the button again. Expected: a second GET request and a newly updated time. HTMX does not cache the fragment.

Common problems:

- **Nothing happens** means `htmx` did not load. Look at the Console and Network tabs for a failed request to `unpkg.com`, and confirm the `script` tag is present in View Source.
- **A 404** means the route path and `hx-get` disagree.
- **The reply appears inside the button** means `hx-target` is missing or does not match an id.
- **The whole page is replaced** means the route returned `demo_page()` or `layout(...)` instead of a fragment.
- **A 500** means the route raised; read the traceback in the terminal.

Success: one click produces one `/demo/message` request and updates only `#demo-output`, with no full-page reload.
</details>

### Section 71: Adding HTMX

<details>
<summary>
Explain how the browser loads and uses the HTMX library.
Explain what an HTML attribute is and how HTMX uses attributes to describe requests.
</summary>

---

A browser does not know about HTMX until a page loads the library. Loading happens with an ordinary `<script>` element:

```html
<script src="https://unpkg.com/htmx.org@2.0.4" defer></script>
```

The browser sends a GET request for that URL, receives JavaScript, and runs it. The `defer` attribute tells the browser to download the file in parallel with the rest of the page but wait until the HTML has been parsed before running it. That matters because HTMX needs the page's elements to exist before it can attach behaviour.

Once running, HTMX scans the document for its own attributes. It also watches for new content inserted later and processes that too.

An **HTML attribute** is extra information written inside an opening tag as `name="value"`. You have already used `href`, `id` and `class`. Attributes do not appear as text on the page; they configure the element.

HTMX uses custom attributes as instructions. `hx-get="/status"` means "when this element is triggered, send a GET to `/status`". `hx-target="#box"` means "put the response here". `hx-swap="innerHTML"` means "replace the contents of that element". There is no separate JavaScript file to maintain: the behaviour is declared where the element is.

Because Python keyword argument names cannot contain hyphens, htpy passes these attributes through a dictionary:

```python
button(**{"hx-get": "/status", "hx-target": "#status"})["Check"]
```

Analogy: `href` tells a link where to go; an `hx-get` attribute tells a button where to ask. Both are labels attached to the element, and the browser-side library reads the label.

This declarative style is why HTMX fits our project: the markup still describes the interface, and the server still produces the HTML.
</details>

<details>
<summary>
Add HTMX to our common page layout.
Create a basic demonstration element using it.
</summary>

---

Add HTMX once, in the shared layout in `app/pages.py`:

```python
HTMX_URL = "https://unpkg.com/htmx.org@2.0.4"


def layout(page_title, content, current=""):
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            link(rel="stylesheet", href="/static/css/app.css"),
            script(src=HTMX_URL, defer=True),
            title[page_title],
        ],
        body[ ... ],
    ]
```

Remove the `script` tag from the standalone `demo_page` from Section 70; one copy in `layout` is enough. Every page that renders through `layout` now has HTMX.

Now add a small demonstration to the dashboard. In `app/pages.py`:

```python
def server_status():
    return div(class_="card")[
        p["Server status"],
        div(id="status-output")[span["Not checked."]],
        button(
            type="button",
            class_="button outline",
            **{
                "hx-get": "/status",
                "hx-target": "#status-output",
                "hx-swap": "innerHTML",
            },
        )["Check server"],
    ]
```

Include `server_status()` in `dashboard_page`, then add the route in `app/main.py`:

```python
@app.get("/status")
def status():
    return HTMLResponse(str(span["Server is running."]))
```

Import `span` from `htpy`. The target is the inner `#status-output` element, so the button survives the swap. If the button were the target, replacing its contents would remove its own label.

The attribute values are plain strings. HTMX reads the selector and the swap mode at request time; htpy does not interpret them. `defer=True` produces a deferred script element, so the library runs after the rest of the head and body have been parsed.

Load `/dashboard` and click **Check server**. The text should change, and the terminal should show `GET /status 200`. We will inspect the request more closely in the next step.
</details>

<details>
<summary>
Inspect the browser network activity and verify that the HTMX request reaches FastAPI.
</summary>

---

Open `/dashboard`, open the developer tools, choose **Network**, tick **Preserve log**, and clear the list.

1. Click **Check server**.
2. Expected: **Server is running.** appears inside the status card. The navigation, heading and footer do not change.
3. In Network, expected: a new request named `status`. Click it. The **Headers** pane should show:
   - Request URL ending in `/status`
   - Request method `GET`
   - Status `200`
   - A request header `HX-Request: true`
4. Open **Response**. Expected: a small fragment such as `<span>Server is running.</span>`. It must not contain `<html>`, `<head>` or `<body>`.
5. In the terminal, expected: `GET /status 200`.
6. Expected: no additional request for `/dashboard`; the document is not reloaded.

The `HX-Request` header is HTMX identifying itself. FastAPI does not need it for this route, but it lets a route distinguish an HTMX request from a normal page request, which we will use later.

Common problems:

- **No request appears** means HTMX is not loaded. Check the Console for a script error and the Network tab for a failed `unpkg.com` request. View Source and confirm the `script` tag is in the head.
- **The button submits the page** means it is inside a form and has no `type="button"`.
- **The text does not change** means `hx-target` does not match an existing id, or the route returned something other than HTML.
- **A stylesheet or script 404** means the URL is wrong; copy it exactly.
- **An old page still behaves the old way** means the browser used a cached document. Reload with Ctrl+Shift+R or Cmd+Shift+R.

Success: the click produces exactly one `/status` request with `HX-Request: true`, the response is a fragment, and the surrounding page remains untouched.
</details>

### Section 72: Server-driven buttons

<details>
<summary>
Explain how an HTML button can trigger a server request using HTMX.
Introduce the idea of a response target.
</summary>

---

An HTML button becomes a server-driven control when it carries an HTMX request attribute. For example:

```html
<button type="button" hx-get="/users/count" hx-target="#user-count">
  Refresh count
</button>
```

`hx-get="/users/count"` says that clicking the button should send a GET request. HTMX listens for the button's click event, sends the request and waits. The server returns HTML, and HTMX inserts it somewhere.

That "somewhere" is the **response target**. `hx-target="#user-count"` names the element whose content will receive the response, using a CSS selector. The selector should point to an element with a stable `id`, such as `user-count`, not to a position such as "the second paragraph".

If you omit `hx-target`, HTMX targets the element that made the request — here, the button — and replaces its contents by default. That is rarely what you want for a button, because the button's label disappears. Naming a separate target is clearer and safer.

`hx-swap` controls how the response is inserted. The default is `innerHTML`, which replaces the target's contents and keeps the target element. `outerHTML` replaces the element itself; `beforeend` appends inside it. Section 73 examines these choices.

A button that is not inside a form does not need `type="button"`, but writing it explicitly prevents accidental form submission if the markup moves later.

Analogy: the button is an intercom call to the front desk. The target is the tray where the reply is placed. Without a named tray, the reply is put back into the intercom itself.

Server-driven buttons keep the action where the user sees it and let FastAPI remain responsible for the data and the HTML.
</details>

<details>
<summary>
Create a button that requests a small HTML fragment from FastAPI.
Generate the fragment using htpy.
</summary>

---

We will add a **Refresh count** button to the dashboard. The server counts the rows in the `users` table and returns the number as a fragment.

Add a count function to `app/database.py`:

```python
def count_users():
    connection = connect()
    try:
        return connection.execute(
            "SELECT COUNT(*) FROM users"
        ).fetchone()[0]
    finally:
        connection.close()
```

Add the page functions to `app/pages.py`:

```python
def dashboard_page(user_count):
    return layout("Dashboard", [
        h2["Dashboard"],
        server_status(),
        div(class_="card")[
            p["Registered users"],
            div(id="user-count")[str(user_count)],
            button(
                type="button",
                class_="button outline",
                **{
                    "hx-get": "/users/count",
                    "hx-target": "#user-count",
                    "hx-swap": "innerHTML",
                },
            )["Refresh count"],
        ],
    ], current="/dashboard")


def user_count_fragment(user_count):
    return span[str(user_count)]
```

Import `span` from `htpy` in `app/pages.py`.

Update the routes in `app/main.py`:

```python
@app.get("/dashboard")
def dashboard():
    return HTMLResponse(
        str(pages.dashboard_page(database.count_users()))
    )


@app.get("/users/count")
def user_count():
    return HTMLResponse(
        str(pages.user_count_fragment(database.count_users()))
    )
```

The route queries the database before it builds HTML; the page function receives plain data, as in earlier sections. The fragment function returns a `<span>`, and `#user-count` receives it via `innerHTML`.

Why a separate fragment route instead of returning the whole dashboard? The page is already on screen. Sending the dashboard again would replace the card, including the button, and could disturb scroll position. The fragment route sends only the number.

The target id must be unique on the page. If two elements share `#user-count`, HTMX updates the first match and the result looks inconsistent.

Click the button. The number should update without the page reloading. The button itself remains because it is outside the target.
</details>

<details>
<summary>
Click the button and verify that the response is inserted into the intended part of the page.
</summary>

---

Open `/dashboard` with at least two users in the database.

1. Note the number shown under **Registered users**.
2. Click **Refresh count**.
3. Expected: the number stays the same and the rest of the card is unchanged.
4. In the Network tab, expected: one `GET /users/count` request, status 200, response body a short `<span>…</span>`. The `/dashboard` document is not requested again.
5. In the terminal, expected: `GET /users/count 200`.

Now prove that the target is the intended element:

1. In the Elements panel, select `#user-count` and confirm it is the small `div` beneath the label, not the card or the button.
2. Add a user in another tab or through `/users/new`, then return and click **Refresh count**.
3. Expected: the displayed number increases by one without a page reload.

Check the button's own contents after the click. Expected: it still reads **Refresh count**. If the label has disappeared, the request targeted the button instead of `#user-count`; remove `hx-target` from the button or correct its selector.

Common problems:

- **Nothing changes** means the response is empty, the route failed, or the target id is wrong. Compare the route's output with the selector.
- **The number appears inside the button** means `hx-target` is missing.
- **The whole dashboard is replaced** means the route returned `dashboard_page(...)` rather than the fragment.
- **A 405 Method Not Allowed** means the button is submitting a form, or the route uses a different method. Set `type="button"`.
- **The count never changes** means the route is using cached data or a different database path.

Success: clicking the button updates only `#user-count`, leaves the button in place, and sends one fragment request.
</details>

### Section 73: Understanding HTMX attributes

<details>
<summary>
Explain the HTMX attributes hx-get, hx-post, hx-target and hx-swap.
Show what each one does.
</summary>

---

HTMX has four attributes that describe almost every request. They are written on the element that triggers the request.

- **`hx-get`** sends an HTTP GET request to the given URL. Use it when the server is only reading: load a count, run a search, fetch a fragment. Repeating it should be safe.
- **`hx-post`** sends an HTTP POST request. Use it when the server will change something: add a record, save an edit, delete a user. HTMX submits the enclosing form's fields with the request; a button can also send a POST on its own.
- **`hx-target`** chooses where the response goes, as a CSS selector. `#user-count` means the element with that id. `this` means the requesting element, and `closest tr` means the nearest enclosing table row. With no target, HTMX uses the requesting element.
- **`hx-swap`** chooses how the response is inserted. `innerHTML` replaces the target's contents and is the default. `outerHTML` replaces the target itself. `beforeend` appends inside the target; `afterbegin` prepends. `none` fetches without inserting anything.

They combine in one element:

```html
<button hx-get="/demo/message"
        hx-target="#output"
        hx-swap="innerHTML">Ask</button>
```

Read it as a sentence: "On click, GET `/demo/message`, put the reply inside `#output`."

Analogy: `hx-get`/`hx-post` choose the request and destination desk; `hx-target` is the delivery address; `hx-swap` is the instruction for unpacking — refill the box, replace the box, or add to what is there.

Two defaults matter. Without `hx-target`, the response replaces the trigger's contents. Without `hx-swap`, it replaces those contents using `innerHTML`. Explicitly naming both makes the intent visible and prevents surprises when markup moves.

The method should match the server's job: reads use GET, changes use POST.
</details>

<details>
<summary>
Create four small examples demonstrating these attributes.
Explain the HTML and FastAPI code.
</summary>

---

We will add a demonstration page with four cards, one per attribute. Each card has a button and its own output element.

Add the page function to `app/pages.py`:

```python
def attributes_demo_page():
    return layout("HTMX attributes", [
        h2["HTMX attributes"],

        section(class_="card")[
            h3["hx-get"],
            button(type="button", class_="button",
                   **{"hx-get": "/demo/get",
                      "hx-target": "#get-result",
                      "hx-swap": "innerHTML"})["Send GET"],
            p(id="get-result")["No response yet."],
        ],

        section(class_="card")[
            h3["hx-post"],
            button(type="button", class_="button",
                   **{"hx-post": "/demo/post",
                      "hx-target": "#post-result",
                      "hx-swap": "innerHTML"})["Send POST"],
            p(id="post-result")["No response yet."],
        ],

        section(class_="card")[
            h3["hx-target"],
            button(type="button", class_="button",
                   **{"hx-get": "/demo/target",
                      "hx-target": "#target-result",
                      "hx-swap": "innerHTML"})["Load into the box"],
            div(id="target-result")[p["This is the target box."]],
        ],

        section(class_="card")[
            h3["hx-swap"],
            button(type="button", class_="button",
                   **{"hx-get": "/demo/append",
                      "hx-target": "#swap-list",
                      "hx-swap": "beforeend"})["Append an item"],
            ul(id="swap-list")[li["First item"]],
        ],
    ])
```

Add the routes to `app/main.py`:

```python
@app.get("/attributes")
def attributes_demo():
    return HTMLResponse(str(pages.attributes_demo_page()))


@app.get("/demo/get")
def demo_get():
    return HTMLResponse(str(span["GET response"]))


@app.post("/demo/post")
def demo_post():
    return HTMLResponse(str(span["POST response"]))


@app.get("/demo/target")
def demo_target():
    return HTMLResponse(
        str(p["This paragraph came from the server."])
    )


@app.get("/demo/append")
def demo_append():
    return HTMLResponse(str(li["Another item"]))
```

Import `li`, `p`, `span` and the other elements used from `htpy`.

What each example teaches:

- The first two buttons differ mainly in `hx-get` versus `hx-post`. The Network tab will show different methods. Server-side, only the route decorated with `@app.post` answers the second.
- The target example puts a whole `div` at `#target-result`; the button is outside it, so the button survives and the existing paragraph is replaced.
- The swap example returns an `li` and uses `beforeend`. The response is appended inside the `ul`, after the first item. If the route returned a `ul`, the result would be a list nested inside a list.

The attribute values are ordinary strings; htpy passes the hyphenated names through `**{...}`.
</details>

<details>
<summary>
Test each example separately and verify that the correct request is sent and the correct content is updated.
</summary>

---

Open `/attributes`. Open Network, preserve the log, and clear it. Test one card at a time.

**1. `hx-get`.** Click **Send GET**. Expected: `#get-result` changes to **GET response**; Network shows `GET /demo/get` with status 200; the response body is `<span>GET response</span>`; the page does not reload.

**2. `hx-post`.** Click **Send POST**. Expected: `#post-result` changes to **POST response**; Network shows `POST /demo/post`, not GET. The terminal shows `POST /demo/post 200`. If it shows GET or 405, the attribute or decorator uses the wrong method.

**3. `hx-target`.** Click **Load into the box**. Expected: the paragraph inside the bordered box is replaced by **This paragraph came from the server.** The button remains above the box. In Elements, confirm the response landed inside `#target-result`; if it landed inside the button, `hx-target` was ignored.

**4. `hx-swap`.** Click **Append an item** twice. Expected: the list contains **First item**, then two **Another item** entries, in that order. The `<ul>` is not duplicated. If the new items appear outside the list, the swap mode or target is wrong; if a second `<ul>` appears, the route returned a list instead of an `<li>`.

For each request, click it and compare **Method**, **Status** and **Response** in the Network panel. Expected: the method matches the attribute, every status is 200, and every response is a small fragment.

Common problems:

- **Wrong method** means the attribute and route decorator disagree.
- **Response in the wrong place** means the target selector is missing, misspelled, or duplicated.
- **Content disappears** means `outerHTML` was used where `innerHTML` was intended.
- **Nothing happens** means HTMX is not loaded or the attribute name is misspelled; check the Console and View Source.

Success: all four examples send the intended method, update only their own region, and use the intended swap mode.
</details>

### Section 74: HTMX forms

<details>
<summary>
Explain how HTMX changes the way forms are submitted.
Explain how the browser can send form data and receive an HTML response without reloading the whole page.
</summary>

---

A normal HTML form submits by asking the browser to navigate. The browser collects the fields, sends them to the form's `action` URL, replaces the whole document with the response and updates the address bar. That is why a page flickers and scroll position is lost.

With HTMX, the form keeps its fields and its `method`/`action` fallback, but adds three attributes:

```html
<form method="post" action="/users"
      hx-post="/users"
      hx-target="#users-panel"
      hx-swap="outerHTML">
```

HTMX intercepts the submit event. It serializes the form's fields exactly as the browser would have, sends them to `/users` with POST, receives an HTML response, and inserts that response at `#users-panel`. The browser does not navigate. The address bar, scroll position and the rest of the page stay as they were.

The server does not need a special API. FastAPI reads the form data as usual, validates it, writes to SQLite and returns HTML. With htpy, that HTML can be the updated panel: a success notification plus the refreshed table.

One important difference is redirects. A normal form often answers a successful POST with `303 See Other`, and the browser follows it to a fresh page. An HTMX request follows redirects too, but the final response is inserted into the target. If the redirect leads to a whole page, a whole page lands inside a small panel. For HTMX, return the fragment directly and use status 200. Keep the redirect only for requests that did not come from HTMX.

Analogy: a normal form submission sends you to another office to read the result. HTMX passes the result back through the hatch.

The fields still need `name` attributes, and server-side validation still matters; only the delivery changed.
</details>

<details>
<summary>
Modify our user registration form to submit through HTMX.
Generate the server response using htpy.
</summary>

---

Update the registration page so the form submits with HTMX and the list below it refreshes.

In `app/pages.py`, give the user panel a stable id:

```python
def users_panel(rows, message=None):
    children = []
    if message:
        children.append(
            div(class_="notification success", role="status")[message]
        )
    children.append(users_table(rows))
    return div(id="users-panel")[children]


def registration_form():
    return form(
        method="post",
        action="/users",
        **{
            "hx-post": "/users",
            "hx-target": "#users-panel",
            "hx-swap": "outerHTML",
        },
    )[
        div(class_="field")[
            label(for_="name")["Name"],
            input(type="text", id="name", name="name", required=True),
        ],
        div(class_="field")[
            label(for_="email")["Email"],
            input(type="email", id="email", name="email", required=True),
        ],
        button(type="submit", class_="button primary")["Add user"],
    ]


def new_user_page(rows):
    return layout("Add a user", [
        h2["Add a user"],
        registration_form(),
        h2["Current users"],
        users_panel(rows),
    ], current="/users/new")
```

The page shows the form and the current list. The form targets `#users-panel`, so a successful request replaces the list and adds a notification, while the form stays where it is.

Update the routes in `app/main.py`:

```python
@app.get("/users/new")
def new_user_form():
    return HTMLResponse(
        str(pages.new_user_page(database.get_users()))
    )


@app.post("/users")
def create_user(
    request: Request,
    user: Annotated[UserCreate, Form()],
):
    try:
        database.add_user(user.name, user.email)
    except sqlite3.IntegrityError:
        return HTMLResponse(
            str(pages.users_panel(
                database.get_users(),
                "That email is already registered.",
            ))
        )
    rows = database.get_users()
    if request.headers.get("HX-Request") == "true":
        return HTMLResponse(
            str(pages.users_panel(rows, "User added."))
        )
    return RedirectResponse("/users", status_code=303)
```

Import `Request` from `fastapi`.

The `method` and `action` attributes are the no-HTMX fallback. HTMX uses `hx-post` and intercepts the submit, so the browser does not navigate. The route returns a fragment for HTMX and a redirect for ordinary submissions.

For now the duplicate-email message is a general notification. The next section replaces it with field-level messages and handles all validation errors.
</details>

<details>
<summary>
Submit the form and verify that the new user appears without a complete page reload.
</summary>

---

Open `/users/new`. Open Network, preserve the log and clear it.

1. Enter `Grace Hopper` and `grace@example.com`.
2. Click **Add user**.
3. Expected on screen: the page does not navigate. A success notification appears above the table, and **Grace Hopper** appears in the row list.
4. In Network, expected: one `POST /users` request with status **200**. Its response body should begin with `<div id="users-panel">` and contain the notification and table. There should be no new request for the `/users/new` document.
5. Expected: the address bar still reads `/users/new`; the page has not scrolled to the top; the form is still present.
6. In the terminal, expected: `POST /users 200`.
7. Check SQLite with a query on `users`; expected: one row with Grace's details.

Test the fallback too. Temporarily disable JavaScript in the browser, or use `curl` without the `HX-Request` header, and submit the form. Expected: the route answers with `303` and the browser follows to `/users`.

Common problems:

- **A full page reload** means HTMX did not attach to the form: check that `hx-post` is present in View Source and that the library loaded.
- **The response replaces the form instead of the list** means `hx-target` points at the wrong element or the id is duplicated.
- **The new user is missing** means the route returned the old rows; query the database before building the page.
- **A 422 is invisible** means the input failed FastAPI validation and HTMX did not swap the error response. That is the subject of the next section.
- **A 500 on a duplicate email** means the `IntegrityError` branch is missing.
- **The form submits normally** means the button is outside the form or the form's tag is malformed.

Success: submitting valid details updates only `#users-panel`, adds the row, and leaves the form and page in place.
</details>

### Section 75: HTMX validation feedback

<details>
<summary>
Explain how server-side validation results can be returned as HTML.
Explain why validation must happen on the server even when the browser performs its own checks.
</summary>

---

Validation is the process of checking that input is acceptable before using it.

**Browser-side validation** is what you see with `required`, `type="email"` or `minlength`. The browser refuses to submit until those conditions pass and shows a small message. It is convenient and fast, but it is not trustworthy. A person can edit the HTML, disable JavaScript, or send a request with `curl`. The browser check is a courtesy, not a guarantee.

**Server-side validation** happens in FastAPI, after the request arrives. Pydantic checks types, required fields and formats. Our route also checks that an email is not already in SQLite, because only the database knows that. If validation fails, the server refuses to save anything and returns an explanation.

HTMX can return that explanation as HTML. Instead of a 422 JSON body, the route returns the form again, with the submitted values filled in and an error message beside each bad field. HTMX swaps that form into place. The person sees what went wrong without losing what they typed.

Why does server validation still matter when the browser already checks? Because the server is the boundary between the public internet and the database. Every request must be checked there, whether it came from our form, a modified form, an automation tool or a future mobile client. Browser checks improve the experience; server checks provide the guarantee.

Analogy: a building may have a sign saying "members only", but the door still needs a lock. The browser message is the sign; server validation is the lock.

In our app, Pydantic supplies the format checks and `sqlite3.IntegrityError` catches duplicate emails. The route turns both into htpy markup.
</details>

<details>
<summary>
Modify the registration form to display validation messages using HTMX.
Use FastAPI for validation and htpy to generate the messages.
</summary>

---

We will replace the general notification with field-level messages. The form will target a wrapper that contains both the form and the list, so one response can update either.

In `app/pages.py`, build the form and the wrapper:

```python
def registration_form(values=None, errors=None):
    values = values or {}
    errors = errors or {}

    def field(name, label_text, input_type):
        described = f"{name}-error" if name in errors else None
        attrs = {"aria-describedby": described} if described else {}
        if name in errors:
            attrs["aria-invalid"] = "true"
        return div(class_="field")[
            label(for_=name)[label_text],
            input(
                type=input_type,
                id=name,
                name=name,
                value=values.get(name, ""),
                **attrs,
            ),
            (p(class_="field-error", id=described)[errors[name]]
             if name in errors else ""),
        ]

    return form(
        method="post",
        action="/users",
        novalidate=True,
        **{
            "hx-post": "/users",
            "hx-target": "#registration-area",
            "hx-swap": "outerHTML",
        },
    )[
        field("name", "Name", "text"),
        field("email", "Email", "email"),
        button(type="submit", class_="button primary")["Add user"],
    ]


def registration_area(rows, values=None, errors=None, message=None):
    children = [registration_form(values, errors)]
    if message:
        children.append(
            div(class_="notification success", role="status")[message]
        )
    children.append(users_panel(rows))
    return div(id="registration-area")[children]
```

`novalidate=True` deliberately disables the browser's built-in checks for this exercise, so every message you see comes from FastAPI. In a production form you would usually keep both layers.

Update `new_user_page` to use the wrapper:

```python
def new_user_page(rows):
    return layout("Add a user", [
        h2["Add a user"],
        registration_area(rows),
    ], current="/users/new")
```

In `app/main.py`, add the validator beside `UserCreate`, because that is where the model is defined:

```python
from pydantic import ValidationError

FRIENDLY = {
    "name": "Enter your name.",
    "email": "Enter a valid email address.",
}


def validate_user(name, email):
    try:
        user = UserCreate(name=name, email=email)
    except ValidationError as exc:
        errors = {}
        for error in exc.errors():
            field = error["loc"][0]
            errors[field] = FRIENDLY.get(field, "Check this value.")
        return None, errors
    return user, {}


@app.post("/users")
def create_user(
    request: Request,
    name: Annotated[str, Form()] = "",
    email: Annotated[str, Form()] = "",
):
    values = {"name": name, "email": email}
    user, errors = validate_user(name, email)

    if user is not None:
        try:
            database.add_user(user.name, user.email)
        except sqlite3.IntegrityError:
            errors["email"] = "That email is already registered."

    rows = database.get_users()
    if errors:
        return HTMLResponse(
            str(pages.registration_area(rows, values, errors))
        )

    if request.headers.get("HX-Request") == "true":
        return HTMLResponse(
            str(pages.registration_area(
                rows, message="User added."
            ))
        )
    return RedirectResponse("/users", status_code=303)
```

The route accepts raw form strings instead of asking FastAPI to validate automatically, because that lets us return HTML messages instead of a 422 JSON response. The helper still uses the `UserCreate` Pydantic model, so the rules are unchanged.

Add CSS for the message to `app/static/css/app.css`:

```css
.field-error {
    color: var(--color-error, #d43934);
    margin: 0.25rem 0 0;
}
```

Why status 200? HTMX swaps successful responses by default. A validation failure is a successful round trip that carries a form explaining the problem, so 200 keeps the swap working. The database write is what failed; the HTTP exchange did not.
</details>

<details>
<summary>
Submit invalid information.
Verify that useful error messages appear and that invalid records are not saved.
</summary>

---

Open `/users/new`. Because the form has `novalidate`, the browser will let invalid values through so the server can respond.

1. Leave **Name** empty and enter `ada@example.com`. Click **Add user**.
2. Expected: the page does not navigate. The form returns with **Enter your name.** below the name field; the email value is still filled in.
3. In Network, expected: `POST /users` with status **200**. The response contains `<div id="registration-area">` and a `<p class="field-error">`.
4. Check SQLite: expected count is unchanged.

5. Enter `Ada Lovelace` and `not-an-email`. Submit.
6. Expected: **Enter a valid email address.** appears below the email field, the name value is preserved, and no row is saved.

7. Enter a name and an email that already exists in the database. Submit.
8. Expected: **That email is already registered.** appears below the email field, and the count stays the same.

9. Enter a new name and a new email. Submit.
10. Expected: a success notification, the new row in the list, and an empty form. The database count increases by one.

To test the server directly, bypass the form:

```bash
curl -i -X POST http://127.0.0.1:8000/users \
  -H "HX-Request: true" \
  -d "name=&email=bad"
```

Expected: status 200 and HTML containing both error messages.

Common problems:

- **A 422 JSON response** means FastAPI validation ran before the route. Accept the fields as plain `Form()` strings and validate inside the route, as shown.
- **Errors appear but the row is still saved** means the write happens before validation or despite `errors` being non-empty.
- **Only one error shows** means the helper returns after the first problem; collect all fields.
- **The message is generic** means Pydantic's text is being shown directly; map it to friendly wording.
- **The page navigates** means `novalidate`/`hx-post` is missing or the target does not exist.

Success: every invalid submission returns HTML errors, preserves the entered values, saves nothing, and leaves the page in place.
</details>

### Section 76: Dynamic search

<details>
<summary>
Explain how dynamic search works.
Introduce the idea of sending search text to the server and returning matching records.
</summary>

---

**Dynamic search** means the result list updates while the person types, without a full page reload. Instead of submitting a form and landing on a new page, the browser sends the current search text to the server and swaps the returned results into a region.

The flow is:

1. The input carries `name="q"`, so its value has a name when sent.
2. `hx-get="/users/panel"` sends the value as a query parameter, producing a URL such as `/users/panel?q=ada`.
3. FastAPI reads `q` and asks SQLite for matching rows.
4. The route renders only the results fragment with htpy.
5. HTMX puts that fragment into the results target.

A naive implementation sends a request on every keystroke. That is noisy and can race: a slow request for `ad` may arrive after a fast request for `ada` and overwrite the newer results. HTMX solves both problems with a **debounce**: `hx-trigger="input changed delay:300ms"` waits until typing has paused for 300 milliseconds, and `changed` avoids sending when the value did not actually change.

The server does the matching. A parameterized SQL `LIKE` condition such as `name LIKE ?` with `%ada%` finds names containing the text; the same condition on email searches addresses. SQLite's `LIKE` is case-insensitive for ordinary ASCII, so `Ada` and `ada` match.

Why server-side search? The browser should not hold the whole table, results must reflect current data, and the server already knows how to query SQLite safely. Sending a small query and receiving HTML keeps one source of truth.

Analogy: asking a librarian for books by an author. You refine the request as you remember more; the librarian checks the catalogue each time rather than you searching every shelf.
</details>

<details>
<summary>
Create a search field for our user list.
Use HTMX to send search requests to FastAPI.
Retrieve matching records from SQLite and generate the results using htpy.
</summary>

---

We will add a search field above the user table and a panel endpoint that returns matching rows.

Add the query to `app/database.py`. The `users` Table and `connect` function from earlier sections already exist; add only the function:

```python
def search_users(term):
    sql = (
        Query.from_(users)
        .select(users.id, users.name, users.email, users.created)
        .where(
            users.name.like(Parameter("?"))
            | users.email.like(Parameter("?"))
        )
        .orderby(users.id)
        .get_sql()
    )
    pattern = f"%{term}%"
    connection = connect()
    try:
        return connection.execute(sql, (pattern, pattern)).fetchall()
    finally:
        connection.close()
```

The `|` is PyPika's OR. Both `?` placeholders are filled with the pattern; the user's text never becomes part of the SQL string. `%` means "any characters", so `ada` matches `Ada Lovelace` and `ada@example.com`.

In `app/pages.py`, replace the users page with a search box and a stable panel:

```python
def search_box(q=""):
    return div(class_="search")[
        label(for_="user-search")["Search users"],
        input(
            type="search",
            id="user-search",
            name="q",
            value=q,
            autocomplete="off",
            placeholder="Name or email",
            **{
                "hx-get": "/users/panel",
                "hx-trigger": "input changed delay:300ms",
                "hx-target": "#users-panel",
                "hx-swap": "outerHTML",
                "hx-include": "this",
            },
        ),
    ]


def users_panel(rows):
    if rows:
        content = users_table(rows)
    else:
        content = p(class_="muted")["No matching users."]
    return div(id="users-panel", **{"aria-live": "polite"})[
        content
    ]


def users_page(rows):
    return layout("Users", [
        h2["Users"],
        search_box(),
        users_panel(rows),
    ], current="/users")
```

The search box sits outside `#users-panel`, so it survives each swap and keeps the typed text.

Add the routes in `app/main.py`:

```python
@app.get("/users")
def users_page():
    return HTMLResponse(
        str(pages.users_page(database.get_users()))
    )


@app.get("/users/panel")
def users_panel(q: str = ""):
    rows = (
        database.search_users(q) if q else database.get_users()
    )
    return HTMLResponse(str(pages.users_panel(rows)))
```

`q` is a query parameter. If it is empty, show everyone; otherwise search. Returning the panel rather than the whole page is what makes the update partial.
</details>

<details>
<summary>
Search for existing names, partial names and names that do not exist.
Verify that results update correctly.
</summary>

---

Open `/users` and make sure the database has several names, including `Ada Lovelace` and `ada@example.com`.

1. Open Network, preserve the log and clear it.
2. Type `Ada` slowly. Expected: after a short pause, the table shows only matching rows; Network shows one `GET /users/panel?q=Ada`, status 200; the response is a fragment beginning with `<div id="users-panel">`.
3. Type quickly, for example `Adal`, without pausing. Expected: only one request after you stop, not one per letter. That is the 300 ms delay.
4. Clear the field. Expected: all users return, with a request whose `q` is empty.
5. Type a partial surname such as `Love`. Expected: Ada still matches.
6. Search for the email fragment `example.com`. Expected: users whose email contains it.
7. Type `zzzz`. Expected: **No matching users.** and an empty result panel.
8. Type `' OR 1=1 --`. Expected: no matches, not every user. The text is treated as data, not SQL.

For each request, inspect the query string and the response. Expected: a `q` parameter carrying exactly what you typed, status 200, and a fragment with no document shell. In the terminal, expected one `GET /users/panel` line per pause.

Common problems:

- **A request per keystroke** means `delay:300ms` is missing or the trigger is wrong.
- **No request at all** means the input is outside the HTMX scope, the attribute is misspelled, or the library is not loaded.
- **The whole page reloads** means the input is in a form that submits normally; remove the form or add `type="button"` to any button.
- **Results never change** means `hx-target` does not match, or the route returns the old rows.
- **An SQL error on an apostrophe** means the term was interpolated into SQL; use the `Parameter` version.
- **All rows appear for nonsense** means the `WHERE` clause is missing.
- **Stale results overwrite newer ones** means the debounce is missing; the delay fixes the common case.

Success: search updates only the panel, debounces typing, matches partial names and emails, and safely handles arbitrary text.
</details>

### Section 77: Pagination

<details>
<summary>
Explain pagination.
Describe why applications divide large collections of records into smaller pages.
</summary>

---

**Pagination** is splitting a large collection into smaller numbered chunks called pages. Instead of sending every user row, the application sends one page at a time: ten rows, then the next ten, and so on.

The server needs three numbers:

- **Page size**: how many records per page, for example 10.
- **Page number**: which chunk is wanted, starting at 1.
- **Offset**: how many rows to skip before the chunk. For page 3 with 10 per page, skip 20.

A SQL query uses `LIMIT` and `OFFSET`:

```sql
SELECT id, name, email, created
FROM users
ORDER BY id
LIMIT 10 OFFSET 20;
```

`ORDER BY` is essential. Without a defined order, the database may return rows in a different order each time, so a record can appear twice or disappear between pages.

The application also needs the total count, so it can work out how many pages exist and whether Next or Previous should be disabled. The page count is `ceil(total / page_size)`, written in Python as `(total + page_size - 1) // page_size`. Always show at least one page, even when there are no records.

Why paginate? A table with 10,000 rows is slow to render, hard to scan and expensive to send. Pages keep responses small and the interface readable. They also give stable URLs such as `/users?page=2`, which can be bookmarked or shared.

Analogy: a printed index split into volumes. Each volume has a manageable size, and the label on the spine tells you which part you are holding. Without volume labels, you would have one enormous book.

HTMX fits naturally: clicking Next asks the server for the next page's rows and replaces the table, leaving the search box and the rest of the page in place.
</details>

<details>
<summary>
Create pagination for the user list.
Use HTMX to request the next page and update the displayed records.
</summary>

---

Add page-aware queries to `app/database.py`:

```python
USERS_PER_PAGE = 10


def count_users(term=""):
    pattern = f"%{term}%"
    connection = connect()
    try:
        if term:
            sql = (
                "SELECT COUNT(*) FROM users "
                "WHERE name LIKE ? OR email LIKE ?"
            )
            return connection.execute(
                sql, (pattern, pattern)
            ).fetchone()[0]
        return connection.execute(
            "SELECT COUNT(*) FROM users"
        ).fetchone()[0]
    finally:
        connection.close()


def get_users_page(page, term="", per_page=USERS_PER_PAGE):
    offset = (page - 1) * per_page
    pattern = f"%{term}%"
    if term:
        sql = (
            "SELECT id, name, email, created FROM users "
            "WHERE name LIKE ? OR email LIKE ? "
            "ORDER BY id LIMIT ? OFFSET ?"
        )
        args = (pattern, pattern, per_page, offset)
    else:
        sql = (
            "SELECT id, name, email, created FROM users "
            "ORDER BY id LIMIT ? OFFSET ?"
        )
        args = (per_page, offset)
    connection = connect()
    try:
        return connection.execute(sql, args).fetchall()
    finally:
        connection.close()
```

The SQL strings are fixed; only the `?` values vary. `LIMIT ? OFFSET ?` binding is clearer in plain sqlite3 than through the query builder, which is why this function uses a parameterized statement directly.

In `app/pages.py`, replace `users_panel` and add pagination:

```python
from urllib.parse import urlencode


def pagination(page, total_pages, q=""):
    def link(label, target, disabled):
        if disabled:
            return span(
                class_="page-link disabled",
                **{"aria-disabled": "true"},
            )[label]
        params = urlencode({"page": target, "q": q})
        return a(
            href="/users?" + params,
            class_="page-link",
            **{
                "hx-get": "/users/panel?" + params,
                "hx-target": "#users-panel",
                "hx-swap": "outerHTML",
            },
        )[label]

    return nav(
        class_="pagination",
        **{"aria-label": "User pages"},
    )[
        link("Previous", max(page - 1, 1), page <= 1),
        span[f"Page {page} of {total_pages}"],
        link("Next", min(page + 1, total_pages),
             page >= total_pages),
    ]


def users_panel(rows, page=1, total_pages=1, q=""):
    content = users_table(rows) if rows else p["No users found."]
    controls = (
        pagination(page, total_pages, q)
        if total_pages > 1 else ""
    )
    return div(id="users-panel", **{"aria-live": "polite"})[
        content,
        controls,
    ]


def users_page(rows, page, total_pages, q=""):
    return layout("Users", [
        h2["Users"],
        search_box(q),
        users_panel(rows, page, total_pages, q),
    ], current="/users")
```

Update the routes to share one loader:

```python
def load_users(page=1, q=""):
    total = database.count_users(q)
    total_pages = max(
        (total + database.USERS_PER_PAGE - 1)
        // database.USERS_PER_PAGE,
        1,
    )
    page = min(max(page, 1), total_pages)
    rows = database.get_users_page(page, q)
    return rows, page, total_pages


@app.get("/users")
def users_page(page: int = 1, q: str = ""):
    rows, page, total_pages = load_users(page, q)
    return HTMLResponse(
        str(pages.users_page(rows, page, total_pages, q))
    )


@app.get("/users/panel")
def users_panel(page: int = 1, q: str = ""):
    rows, page, total_pages = load_users(page, q)
    return HTMLResponse(
        str(pages.users_panel(rows, page, total_pages, q))
    )
```

The full-page route and the fragment route share `load_users`, so their math cannot drift. `page` is clamped so `/users?page=999` shows the last page rather than an empty table. Pagination links carry `q`, so moving to page 2 keeps the current search filter. The combined query makes the separate `search_users` function redundant; remove it if nothing else calls it.
</details>

<details>
<summary>
Create enough sample records to fill multiple pages.
Verify that moving between pages displays the correct records without a full-page reload.
</summary>

---

Start from an empty `users` table. If it contains records, delete them first. Run this once from the project root:

```bash
python -c "
from app import database
for i in range(1, 26):
    database.add_user(f'Test User {i}', f'test{i}@example.com')
"
```

Expected: 25 new rows. Confirm:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT COUNT(*) FROM users').fetchone()[0]); c.close()"
```

Open `/users`. Expected: at most 10 rows, **Page 1 of 3**, **Previous** disabled, **Next** enabled.

1. Click **Next**. Expected: rows 11–20, **Page 2 of 3**, both buttons enabled, no full-page reload. Network shows `GET /users/panel?page=2&q=`, status 200, a fragment containing `<div id="users-panel">`.
2. Click **Next** again. Expected: the last five rows, **Page 3 of 3**, **Next** disabled.
3. Click **Previous**. Expected: page 2, with the same ten rows as before, in the same order.
4. Return to page 1 and confirm its rows are unchanged. No row should appear on two pages.
5. Search for `Test User`. Expected: all 25 users still match, with pagination reflecting the filtered count. Page 2 of that search must keep `q=Test User`.
6. Visit `/users?page=999` directly. Expected: the last valid page, not an empty table or a 500.
7. Clear the search and confirm the full three pages return.

Common problems:

- **Rows repeat or vanish between pages** means `ORDER BY` is missing.
- **Page 2 shows page 1** means `OFFSET` is not `(page - 1) * page_size`.
- **The controls never disable** means the page/total comparison is wrong.
- **A full reload** means the links lack `hx-get` or the target is wrong; keep real `href` values for fallback.
- **The search filter disappears on page 2** means `q` is missing from the pagination URLs.
- **An empty page at the end** means the total was computed without ceiling division, or `page` is not clamped.

Success: 25 records split into 10, 10 and 5; navigation updates only the panel; boundaries and search filters behave correctly.
</details>

### Section 78: Inline editing

<details>
<summary>
Explain inline editing.
Describe how an application can allow someone to edit a record directly within a table or list.
</summary>

---

**Inline editing** lets a person change a record directly where it is displayed, usually inside a table row or list item, instead of navigating to a separate edit page.

The interface has two modes for one row:

- **Display mode** shows the values and an **Edit** button.
- **Edit mode** replaces the row with a small form containing the current values, plus **Save** and **Cancel**.

Inline editing suits quick changes to one or two fields: correcting a name, fixing an email address. It keeps the surrounding list visible, so the person retains context and does not lose their place. It is a poor fit for large forms, many fields, or changes that need explanation; those deserve a dedicated page.

The key question is where the mode lives. It can be browser state or server state. In this section we keep it server-driven: clicking Edit asks FastAPI for a fragment containing the row's form, and the response replaces that row. Save posts the form and returns the display row; Cancel asks for the display row again. Each transition is an ordinary HTMX swap.

The target must be the whole row, not one cell. Replacing a single `<td>` cannot change the row from five cells to a form, and returning a `<tr>` inside a `<td>` produces invalid HTML. Give each row a stable id such as `user-row-7`, target it with `outerHTML`, and return a complete `<tr>`.

Analogy: editing a line in a ledger. You do not take the ledger away; you lay a correction slip over that line, write the change, then remove the slip.

Inline editing should still validate on the server. A bad email must return edit mode with an error, not silently save.
</details>

<details>
<summary>
Allow a user record to be edited directly in our table.
Use HTMX to display an editing form and submit the changes.
</summary>

---

We will make each table row editable in place. The row id gives each request a stable target.

In `app/pages.py`, replace the row-building part of `users_table` with two functions:

```python
def user_row(row):
    user_id = row["id"]
    return tr(id=f"user-row-{user_id}")[
        td[str(user_id)],
        td[row["name"]],
        td[row["email"]],
        td[str(row["created"])],
        td[
            button(
                type="button",
                class_="button small",
                **{
                    "hx-get": f"/users/{user_id}/row/edit",
                    "hx-target": f"#user-row-{user_id}",
                    "hx-swap": "outerHTML",
                },
            )["Edit"]
        ],
    ]


def user_edit_row(row, values=None, errors=None):
    user_id = row["id"]
    values = values or {
        "name": row["name"],
        "email": row["email"],
    }
    errors = errors or {}

    def message(field):
        if field in errors:
            return p(class_="field-error")[errors[field]]
        return ""

    return tr(id=f"user-row-{user_id}", class_="editing")[
        td(colspan="5")[
            form(
                **{
                    "hx-post": f"/users/{user_id}/row",
                    "hx-target": f"#user-row-{user_id}",
                    "hx-swap": "outerHTML",
                }
            )[
                input(
                    type="text",
                    name="name",
                    value=values.get("name", ""),
                    **{"aria-label": "Name"},
                ),
                message("name"),
                input(
                    type="email",
                    name="email",
                    value=values.get("email", ""),
                    **{"aria-label": "Email"},
                ),
                message("email"),
                button(
                    type="submit",
                    class_="button primary small",
                )["Save"],
                button(
                    type="button",
                    class_="button small",
                    **{
                        "hx-get": f"/users/{user_id}/row",
                        "hx-target": f"#user-row-{user_id}",
                        "hx-swap": "outerHTML",
                    },
                )["Cancel"],
            ]
        ]
    ]


def users_table(rows):
    return div(class_="table-wrapper")[
        table(class_="striped")[
            caption["Users"],
            thead[
                tr[
                    th(scope="col")["ID"],
                    th(scope="col")["Name"],
                    th(scope="col")["Email"],
                    th(scope="col")["Created"],
                    th(scope="col")["Actions"],
                ]
            ],
            tbody[[user_row(row) for row in rows]],
        ]
    ]
```

The edit row returns one `<td>` with `colspan="5"`, so the row still spans the table. The `aria-label` attributes give the unlabelled inline inputs accessible names.

Add three routes in `app/main.py`:

```python
@app.get("/users/{user_id}/row")
def user_row(user_id: int):
    row = database.get_user_by_id(user_id)
    if row is None:
        return HTMLResponse(
            str(p("User not found.")), status_code=404
        )
    return HTMLResponse(str(pages.user_row(row)))


@app.get("/users/{user_id}/row/edit")
def user_edit_row(user_id: int):
    row = database.get_user_by_id(user_id)
    if row is None:
        return HTMLResponse(
            str(p("User not found.")), status_code=404
        )
    return HTMLResponse(str(pages.user_edit_row(row)))


@app.post("/users/{user_id}/row")
def save_user_row(
    user_id: int,
    name: Annotated[str, Form()] = "",
    email: Annotated[str, Form()] = "",
):
    row = database.get_user_by_id(user_id)
    if row is None:
        return HTMLResponse(
            str(p("User not found.")), status_code=404
        )
    user, errors = validate_user(name, email)
    values = {"name": name, "email": email}
    if user is not None:
        try:
            database.update_user(user_id, user.name, user.email)
        except sqlite3.IntegrityError:
            errors["email"] = "That email belongs to another user."
    if errors:
        return HTMLResponse(
            str(pages.user_edit_row(row, values, errors))
        )
    return HTMLResponse(
        str(pages.user_row(
            database.get_user_by_id(user_id)
        ))
    )
```

`validate_user` is the helper from Section 75, in `app/main.py`. The Save route returns either the edit row with errors or the display row; both are complete `<tr>` elements.

Why the per-row id? A table may contain twenty rows. A response must replace one of them, not all of them, and not one cell. `#user-row-7` is unique and stable.
</details>

<details>
<summary>
Edit a record and verify that the new information appears in the table and persists in SQLite.
</summary>

---

Open `/users` and choose a user to edit.

1. Click **Edit** on one row. Expected: that row becomes a form containing the current name and email, with **Save** and **Cancel**. The other rows, headings and page do not move.
2. In Network, expected: `GET /users/<id>/row/edit`, status 200, response starts with `<tr id="user-row-<id>">`.
3. Change the name, then click **Save**. Expected: the row returns to display mode with the new name; Network shows `POST /users/<id>/row`, status 200, response a `<tr>`.
4. Check SQLite directly:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT name, email FROM users WHERE id = ?', (7,)).fetchone()); c.close()"
```

Replace `7` with the id of the row you edited. Expected: the new name and the same id.
5. Reload `/users`. Expected: the new value persists; it was written, not just displayed.
6. Click **Edit** again and change the name to something temporary. Click **Cancel**. Expected: the original value returns, no POST is sent, and SQLite is unchanged.
7. Click **Edit** and enter an email that belongs to another user. Click **Save**. Expected: the row stays in edit mode, shows **That email belongs to another user.**, and SQLite is unchanged.
8. Enter an empty name. Expected: the row stays in edit mode with a validation message.

Common problems:

- **The new row appears inside the old row** means the target or swap mode is wrong. Use `hx-target="#user-row-<id>"` and `hx-swap="outerHTML"`, and return a complete `<tr>`.
- **The table collapses or shows stray cells** means the response is a `<td>` or `<div>` rather than a `<tr>`.
- **Save reloads the page** means the form lacks `hx-post` or the submit button is outside it.
- **Cancel saves** means the Cancel button has `type="submit"`; set `type="button"`.
- **A 422 response is invisible** means FastAPI validation rejected the input before the route; accept raw `Form()` values and validate in the route.
- **The edit form targets the wrong row** means the id in the target and the URL do not match.

Success: Edit swaps one row, Save persists and returns a display row, Cancel changes nothing, and invalid input stays in edit mode with a message.
</details>

### Section 79: Consolidate HTMX

<details>
<summary>
Review the role of HTMX.
Explain when we should use HTMX and when a normal page request is simpler.
</summary>

---

HTMX's role is narrow and useful: it lets part of a page talk to the server and update itself. The server still owns the data, validation and HTML; HTMX only carries the request and places the response.

Use HTMX when the surrounding page should remain intact:

- Adding, editing or deleting one row in a list.
- Refreshing a count or a small dashboard card.
- Search, filtering and pagination.
- Field-level validation messages.
- Inline editing.
- Loading or refreshing one panel without disturbing the rest.

Use a normal page request when the whole page should change:

- Navigating between major areas: home, dashboard, users, about.
- A form whose success should open a different page with its own URL.
- A multi-step flow where each step deserves its own URL and Back button.
- Error pages, 404s and anything a person may bookmark or share.
- Forms whose natural outcome is a redirect to a new page.

The test is not "could this be AJAX?" but "should the rest of the page survive?" If the answer is no, a normal request is simpler and more robust. A full-page request updates the address bar, history and scroll position automatically; an HTMX swap does not.

Each HTMX endpoint also adds a fragment route to maintain, so reserve them for high-value interactions.

Analogy: a normal page request moves you to another room. HTMX changes one picture on the wall of the room you are in. Do not rebuild the room to change the picture, and do not change a picture when the task is to move.

The rule for our application: server-driven fragments for actions inside the users list, normal navigation for moving between areas.
</details>

<details>
<summary>
Review the application and implement any remaining useful server-driven interactions.
Avoid adding unnecessary AJAX or JavaScript code.
</summary>

---

Review the application against the list above. Our main interactions already exist: adding a user, searching, pagination and inline editing. The remaining useful work is small and improves reliability without adding a client-side framework.

**1. Add a refresh action.** A list can become stale after another tab changes it. In `users_panel`, add:

```python
button(
    type="button",
    class_="button small",
    **{
        "hx-get": "/users/panel",
        "hx-target": "#users-panel",
        "hx-swap": "outerHTML",
    },
)["Refresh"]
```

The route already returns the panel, so no new endpoint is needed.

**2. Prevent double submissions.** On the registration and inline edit forms, add:

```python
**{"hx-disabled-elt": "find button[type='submit']"}
```

While the request is in flight, HTMX disables the submit button, so a second click cannot send a duplicate POST. This is built into HTMX; no JavaScript is needed.

**3. Show progress for slow requests.** Add a small indicator beside the search field:

```python
span(id="search-spinner", class_="htmx-indicator")["Searching…"]
```

Point the search input at it with `"hx-indicator": "#search-spinner"`. Add to `app/static/css/app.css`:

```css
.htmx-indicator { opacity: 0; }
.htmx-request .htmx-indicator,
.htmx-request.htmx-indicator { opacity: 1; }
```

HTMX adds the `htmx-request` class to the requesting element for the duration of the request.

**4. Improve the empty state.** When search returns nothing, show **No matching users** and keep the search text. `users_panel` already does this.

What not to add: a client-side router, a JSON API, a JavaScript fetch wrapper, or HTMX attributes that duplicate normal navigation. The navigation bar should remain ordinary links; converting it to AJAX would cost history, bookmarking and clarity for no benefit.

Test each change before keeping it. If a fragment endpoint is not clearly better than a full request, remove it.
</details>

<details>
<summary>
Test forms, search, pagination and inline editing.
Verify that every HTMX endpoint returns the correct HTML fragment.
</summary>

---

Test every HTMX path and inspect the response itself, not only the rendered page. Run the server and open the browser's Network tab.

For each request below, expected: the method and status shown, an HTML fragment body beginning with the element named, and no document shell (`<!doctype`, `<html>`, `<head>`, `<body>`).

| Interaction | Request | Fragment begins with |
|---|---|---|
| Add a user | `POST /users` | `<div id="registration-area">` |
| Search | `GET /users/panel?q=…` | `<div id="users-panel">` |
| Next page | `GET /users/panel?page=2…` | `<div id="users-panel">` |
| Edit a row | `GET /users/7/row/edit` | `<tr id="user-row-7">` |
| Save a row | `POST /users/7/row` | `<tr id="user-row-7">` |
| Cancel a row | `GET /users/7/row` | `<tr id="user-row-7">` |
| Refresh | `GET /users/panel` | `<div id="users-panel">` |

Exercise each from the page, then confirm:

1. Adding a valid user updates the list; adding an invalid one returns messages and saves nothing.
2. Search filters on name and email; clearing restores everyone; nonsense shows the empty state.
3. Pagination shows distinct rows and disables the boundary controls.
4. Inline edit, save and cancel each replace exactly one row.
5. Every request has `HX-Request: true`, except direct browser visits that you use as fallback tests.
6. The terminal shows one line per interaction and no 500s.

You can inspect a fragment without a browser:

```bash
curl -s -H "HX-Request: true" "http://127.0.0.1:8000/users/panel?q=ada"
```

Expected: a `<div id="users-panel">` fragment.

Common failures:

- **A full document arrives in a swap** means the route called `layout(...)` or returned a page function.
- **Nothing swaps on an error** means the route returned 4xx/5xx; HTMX swaps successful responses by default. Return 200 with an error fragment for validation.
- **The target is stale** means an id changed between the page and the response.
- **A redirect lands a full page in a panel** means an HTMX path is using `RedirectResponse`.
- **Duplicate rows after a save** means the response returned the whole table where one row was expected.

Success: every interaction sends the intended request, receives the intended fragment, updates only its target, and leaves unrelated page regions unchanged.
</details>

## Phase 9: Introducing Alpine.js

**Objective:** Add small interactive features that do not require a server request.

### Section 80: What is Alpine.js?

<details>
<summary>
Introduce Alpine.js.
Explain that it adds small interactive behaviours directly to HTML.
Explain the difference between HTMX, which communicates with the server, and Alpine.js, which manages local browser interactions.
</summary>

---

**Alpine.js** is a small JavaScript library for adding interactive behaviour directly to HTML. Instead of writing a separate JavaScript file with selectors and event listeners, you put short expressions in HTML attributes:

```html
<div x-data="{ open: false }">
  <button type="button" @click="open = !open">Toggle</button>
  <p x-show="open">This message can be hidden.</p>
</div>
```

`x-data` declares a small piece of state and the region it belongs to. `open` starts as `false`. `@click` runs an expression when the button is clicked; `open = !open` flips the value. `x-show` displays or hides the paragraph based on that value. Alpine updates the page immediately, in the browser, with no request.

That is the key difference from HTMX:

- **HTMX communicates with the server.** It sends a request and places returned HTML into the page. Use it when data must be read or changed.
- **Alpine.js manages local browser state.** It opens menus, shows modals, switches tabs and tracks temporary values. Use it when nothing outside the browser needs to know.

They complement each other. A modal's open/closed state is local: Alpine owns it. The deletion the modal confirms changes stored data: HTMX sends it. Neither library should do the other's job.

Alpine is small, has no build step, and works with the HTML that htpy already generates. It does not replace the server or render database records. The server remains the source of truth; Alpine handles the small interactions around it.

Analogy: HTMX is the telephone to the kitchen. Alpine is the light switch in the dining room. Calling the kitchen to turn on a light would be absurd; flipping a switch cannot cook dinner.

This section adds the first switch. The next section installs Alpine in the shared layout.
</details>

<details>
<summary>
Create a small Alpine.js example that opens and closes a message when a button is clicked.
</summary>

---

Build a standalone demonstration page, as we did for HTMX. Section 81 will move the script into the shared layout.

In `app/pages.py`:

```python
ALPINE_URL = (
    "https://cdn.jsdelivr.net/npm/alpinejs@3.14.8/dist/cdn.min.js"
)


def alpine_demo_page():
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            style["[x-cloak] { display: none !important; }"],
            script(src=ALPINE_URL, defer=True),
            title["Alpine demo"],
        ],
        body[
            main(class_="container")[
                h1["Alpine demo"],
                div(**{"x-data": "{ open: false }"})[
                    button(
                        type="button",
                        class_="button primary",
                        **{
                            "@click": "open = !open",
                            ":aria-expanded": "open",
                        },
                    )["Toggle message"],
                    p(
                        class_="notification",
                        **{"x-show": "open", "x-cloak": True},
                    )["This message is controlled by Alpine."],
                ],
            ]
        ],
    ]
```

Add the route in `app/main.py`:

```python
@app.get("/alpine-demo")
def alpine_demo():
    return HTMLResponse(str(pages.alpine_demo_page()))
```

Import `style` from `htpy`.

What each part does:

- `x-data="{ open: false }"` creates a component scope with one property. Every `x-` expression inside this `div` can read and change `open`.
- `@click="open = !open"` is shorthand for `x-on:click`. It toggles the boolean.
- `x-show="open"` sets `display: none` when the expression is false and restores the element when it is true. The element stays in the DOM.
- `:aria-expanded="open"` is shorthand for `x-bind:aria-expanded`. It keeps the accessibility state in sync with the visible state.
- `x-cloak` prevents a flash of the message before Alpine starts. The CSS rule hides any element carrying it until Alpine removes the attribute.
- `defer=True` lets Alpine run after the document is parsed. The library then scans the page for `x-` attributes.

Unlike the HTMX demo, this page needs no server route for the interaction. The only request after the page loads is for the Alpine script itself.
</details>

<details>
<summary>
Open the page and test the button.
Verify that the message appears and disappears without a server request.
</summary>

---

Open `http://127.0.0.1:8000/alpine-demo`.

1. Expected on load: the heading, the **Toggle message** button, and no message. The message must not flash briefly before disappearing; `x-cloak` prevents that.
2. Open the Network tab, preserve the log and clear it.
3. Click **Toggle message**. Expected: the message appears immediately. Network gains no entries.
4. Click again. Expected: the message disappears. Network still gains no entries.
5. In the terminal, expected: no new request lines. The interaction never reached FastAPI.
6. Inspect the button in the Elements panel. Expected: it has `aria-expanded="true"` while the message is shown and `aria-expanded="false"` while hidden. The paragraph should have `style="display: none;"` when hidden.
7. Reload the page with Ctrl+Shift+R and repeat. Expected: the message starts hidden again. This state lives in the browser's memory and resets.

Common problems:

- **Nothing happens** means Alpine did not load. Check the Console for an error and the Network tab for a failed `cdn.jsdelivr.net` request.
- **An expression error in the Console** means the JavaScript in `x-data` or `@click` has a typo. The expression is real JavaScript, not HTML.
- **The message is always visible and `x-cloak` has no effect** means the CSS rule is missing.
- **The message flashes on load** means `x-cloak` or its CSS is missing.
- **`aria-expanded` never changes** means the binding is missing or misspelled.
- **The page reloads when you click** means the button is inside a form and defaults to submit; set `type="button"`.

Success: clicking toggles the message with zero network requests, the accessibility state follows, and a reload resets the state.
</details>

### Section 81: Adding Alpine.js

<details>
<summary>
Explain how Alpine.js is loaded in the browser.
Introduce its basic declarative HTML attributes.
</summary>

---

Alpine.js is loaded with one `<script>` element, usually in the page's `<head>`:

```html
<script src="https://cdn.jsdelivr.net/npm/alpinejs@3.14.8/dist/cdn.min.js"
        defer></script>
```

The browser downloads the file and, because of `defer`, runs it after the HTML has been parsed. Alpine then walks the document looking for its attributes. It also watches for DOM changes, so content inserted later by HTMX is initialized automatically. That last property matters for our application: an HTMX swap can bring in a modal, menu or tab set, and Alpine will pick it up.

Alpine's core attributes are declarative:

- **`x-data`** declares a component and its initial state. Everything inside the element shares that state.
- **`x-show`** hides an element with `display: none` when its expression is false.
- **`x-text`** sets an element's text from an expression, escaping it.
- **`x-bind`** (short form `:`) sets an HTML attribute from an expression, such as `:aria-expanded="open"` or `:class="{ active: tab === 'users' }"`.
- **`x-on`** (short form `@`) listens for an event, such as `@click="open = !open"`.
- **`x-model`** binds a form control's value to a state property in both directions.

Expressions are small JavaScript snippets evaluated against the component's scope. You do not write a `script` block or a function for each one. For anything larger than a single expression, Alpine has `x-data` with methods, but our interactions are small.

Alpine has no build step and no component files. It also has no server access: it cannot query SQLite or validate on the server. That boundary is the point. HTML structure comes from htpy, appearance from Chota, server communication from HTMX, and local behaviour from Alpine.
</details>

<details>
<summary>
Add Alpine.js to our common application layout.
Create a simple interactive component.
</summary>

---

Add Alpine to the shared layout in `app/pages.py`:

```python
ALPINE_URL = (
    "https://cdn.jsdelivr.net/npm/alpinejs@3.14.8/dist/cdn.min.js"
)


def layout(page_title, content, current=""):
    return html[
        head[
            meta(charset="utf-8"),
            link(rel="stylesheet", href=CHOTA_URL),
            link(rel="stylesheet", href="/static/css/app.css"),
            script(src=HTMX_URL, defer=True),
            script(src=ALPINE_URL, defer=True),
            title[page_title],
        ],
        body[ ... ],
    ]
```

Remove the Alpine script and `x-cloak` style from `alpine_demo_page`; both now come from the layout and stylesheet. Script order matters only when a plugin is added; for the core library, place Alpine after HTMX in the head.

Add `[x-cloak]` to `app/static/css/app.css`:

```css
[x-cloak] {
    display: none !important;
}
```

Create a small component in `app/components.py`:

```python
def dismissible_notice(message):
    return div(
        class_="notification",
        role="status",
        **{
            "x-data": "{ visible: true }",
            "x-show": "visible",
        },
    )[
        span[message],
        button(
            type="button",
            class_="button small",
            **{
                "@click": "visible = false",
                "aria-label": "Dismiss notification",
            },
        )["Dismiss"],
    ]
```

Include it on the dashboard:

```python
from app import components


def dashboard_page(user_count):
    return layout("Dashboard", [
        h2["Dashboard"],
        components.dismissible_notice("Welcome back."),
        ...
    ], current="/dashboard")
```

The component's state is created when Alpine initializes it. `visible` starts true, so the notice is shown. Clicking **Dismiss** sets it to false, and `x-show` hides the whole notice. Nothing is sent to the server, and the notice returns on the next page load because its initial state is always true.

This is a real improvement: a message can be dismissed without a page reload or a database change. The next sections use the same pattern for menus, dialogs and panels.
</details>

<details>
<summary>
Verify that the component responds to user actions.
Check the browser console for errors.
</summary>

---

Open `/dashboard`.

1. Expected on load: a **Welcome back.** notification with a **Dismiss** button. It should not flash and then disappear; that would mean `x-cloak` is missing or the state starts false.
2. Open the Console. Expected: no red errors. Warnings about development mode are fine.
3. Open Network, preserve the log and clear it.
4. Click **Dismiss**. Expected: the notice disappears immediately; the dashboard heading and other cards stay; Network gains no request.
5. Reload the page. Expected: the notice returns. Its open state is not saved.
6. In Elements, inspect the notice before dismissing. Expected: it has `x-data` and `x-show`; Alpine may also add internal attributes. After clicking, expected: `style="display: none;"` on the notice.
7. Disable JavaScript, reload, and inspect. Expected: the notice is visible, because `x-show` has not run. That is a useful reminder that Alpine-dependent controls need a no-JS fallback or must be non-essential.

Common problems:

- **`Alpine is not defined`** means the script failed to load or is not in the layout. Check Network and View Source.
- **`x-data` expression error** means the JavaScript object is malformed, often a missing quote or comma. Alpine reports the expression in the Console.
- **The component initializes twice** can produce strange toggles; confirm the script appears once in the page source.
- **A flash before Alpine runs** means `x-cloak` is missing or the CSS rule is absent or overridden.
- **Clicking Dismiss reloads the page** means the button is inside a form and defaults to submit; set `type="button"`.
- **The notice never hides** means `x-show` or the `visible` property is misspelled.

Success: one click hides the notice with no server request, the Console is clean, and a reload restores the initial state.
</details>

### Section 82: Dropdown menus

<details>
<summary>
Explain how dropdown menus work.
Introduce the idea of an open or closed state.
</summary>

---

A **dropdown menu** is a button that reveals a short list of choices when activated. The list is hidden most of the time, which keeps the interface compact.

The essential idea is **open/closed state**: one boolean value saying whether the menu is currently visible. Clicking the trigger flips it. Clicking a menu item, pressing Escape, or clicking outside closes it. The menu itself is ordinary HTML; only its visibility changes.

Good dropdown behaviour includes:

- A real `<button>` as the trigger, with `type="button"` so it does not submit a form.
- `aria-expanded="true"` or `"false"` so assistive technology announces the state.
- `aria-controls` naming the menu's id.
- Real links or buttons inside the menu, reachable with Tab.
- Closing on Escape and returning focus to the trigger.
- Closing when the pointer clicks outside.

Dropdowns are local interface state. Opening a menu must not ask the server. The menu's contents might be links that trigger HTMX requests later, but the act of opening is pure browser behaviour, which is exactly Alpine's role.

Avoid hover-only menus. They are hard to use with a keyboard and touch screens, and they close unexpectedly when the pointer moves. A click or keyboard activation is more predictable.

Analogy: a desk drawer. Pulling it open reveals the contents; pushing it closed hides them. The drawer does not consult a filing clerk, and its open state is not stored in a database.

Keep menus short. A dropdown with twenty items is harder to use than a small page or a searchable list. For our application, the account menu will hold a few navigation links.
</details>

<details>
<summary>
Create a dropdown menu using Alpine.js and Chota.
Allow the menu to open and close.
</summary>

---

We will add an account dropdown to the navigation using Alpine and a little CSS.

In `app/components.py`, add:

```python
def account_menu():
    return div(
        class_="dropdown",
        **{
            "x-data": "{ open: false }",
            "@click.outside": "open = false",
            "@keydown.escape.window": (
                "if (open) { open = false; "
                "$refs.trigger.focus() }"
            ),
        },
    )[
        button(
            type="button",
            class_="button",
            **{
                "@click": "open = !open",
                ":aria-expanded": "open",
                "aria-controls": "account-menu",
                "x-ref": "trigger",
            },
        )["Account"],
        div(
            id="account-menu",
            class_="dropdown-menu",
            **{"x-show": "open", "x-cloak": True},
        )[
            a(href="/dashboard")["Dashboard"],
            a(href="/users")["Users"],
            a(href="/users/new")["Add user"],
        ],
    ]
```

Include `account_menu()` in the navigation in `app/pages.py`, beside the other links.

Add the positioning CSS to `app/static/css/app.css`:

```css
.dropdown { position: relative; display: inline-block; }
.dropdown-menu {
    position: absolute;
    right: 0;
    top: 100%;
    min-width: 10rem;
    background: #ffffff;
    border: 1px solid #d0d0d0;
    border-radius: 4px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.12);
    z-index: 50;
}
.dropdown-menu a {
    display: block;
    padding: 0.5rem 0.75rem;
}
.dropdown-menu a:hover,
.dropdown-menu a:focus {
    background: #f2f2f2;
}
```

How it works:

- `x-data` creates `open` in the dropdown's scope.
- Clicking the button flips `open`. `x-show` shows or hides the menu.
- `aria-expanded` is bound to the same value. `aria-controls` points to the menu id.
- `@click.outside` is on the outer component, so a click on the trigger is inside and does not immediately close the menu. A click elsewhere closes it.
- Escape closes the menu and returns focus to the trigger. The guard avoids stealing focus when the menu is already closed.
- `x-ref="trigger"` gives the trigger a name so the Escape handler can focus it.

The menu entries are real links, so keyboard users can Tab to them and the browser's normal navigation still works.
</details>

<details>
<summary>
Click the menu button several times.
Verify that the menu opens and closes correctly and can be operated using the keyboard.
</summary>

---

Open any page that shows the navigation.

1. Click **Account**. Expected: the menu opens below the button. The button should not trigger navigation or a request; Network stays empty.
2. Click **Account** again. Expected: the menu closes.
3. Open it, then click elsewhere on the page. Expected: it closes.
4. Open it, then press Escape. Expected: it closes and focus returns to the **Account** button, with a visible focus ring.
5. With the menu closed, press Tab until **Account** is focused, then press Enter or Space. Expected: the menu opens. This proves the trigger is a real button.
6. With the menu open, press Tab. Expected: focus moves into the first menu link, then the next. Press Enter on **Users**. Expected: `/users` opens as a normal page.
7. Mouse over the closed button without clicking. Expected: nothing opens. The menu is click-driven, not hover-only.
8. Check the Network tab throughout. Expected: no request when the menu opens or closes; a request only when a menu link is followed.

Common problems:

- **The menu appears in the wrong place** means the container is not `position: relative` or the menu is not `position: absolute`.
- **The menu is clipped** means an ancestor has `overflow: hidden`; move the dropdown or change the overflow.
- **Clicking outside does not close it** means `@click.outside` is missing or is on an element that excludes the trigger.
- **Clicking the button immediately closes it** means the outside handler is on the menu rather than the outer component. Put it on the element that contains both the trigger and the menu.
- **The menu flashes on load** means `x-cloak` or its CSS is missing.
- **Escape closes the menu but focus is lost** means the handler does not call `$refs.trigger.focus()`.
- **No keyboard access** may mean the trigger is a `div` or `span`; use a `<button>`.

Success: the menu toggles by click and keyboard, closes on outside click and Escape, returns focus, makes no requests, and its links navigate normally.
</details>

### Section 83: Modal dialogs

<details>
<summary>
Explain what a modal dialog is and when applications use one.
Explain the importance of keyboard focus and accessible controls.
</summary>

---

A **modal dialog** is a window that appears over the page and temporarily blocks interaction with the content behind it. It asks for a decision or a small piece of information before the person continues: "Delete this user?", "Enter a new name", "Discard these changes?"

Applications use modals for short, focused tasks where leaving the page would lose context. They are a poor choice for long forms or bookmarkable content. Using one for every message causes **alert fatigue**, and people start dismissing without reading.

Accessibility is not optional here:

- **Focus must move into the dialog** when it opens. Otherwise a keyboard user is still tabbing through the page behind it.
- **Focus must stay inside** while the dialog is open. Tabbing should cycle through the dialog's controls, not escape to background links.
- **Escape must close it**, and closing must return focus to the control that opened it.
- **The dialog needs a name**, usually via `aria-labelledby` pointing at its heading, and `role="dialog"` with `aria-modal="true"`.
- **The background should be visually dimmed** and should not scroll while the dialog is open.

The distinction matters most for destructive operations. Opening a confirmation dialog changes nothing. The deletion happens only when the person confirms and a request reaches the server. Cancel must be a true no-op.

Analogy: a bank teller asks "Are you sure?" before transferring money. The question is not the transfer; the transfer happens after you say yes.

Our modal will combine both tools: Alpine controls whether the dialog is visible and where focus goes; HTMX sends the request only after confirmation. Section 85 connects those pieces for deletion. Here we build and test the dialog itself.
</details>

<details>
<summary>
Create a modal dialog using Alpine.js.
Allow the user to open and close it.
</summary>

---

We will build a reusable help dialog. Add the official Alpine focus plugin before the core script in `layout` in `app/pages.py`:

```python
FOCUS_URL = (
    "https://cdn.jsdelivr.net/npm/"
    "@alpinejs/focus@3.14.8/dist/cdn.min.js"
)


script(src=HTMX_URL, defer=True),
script(src=FOCUS_URL, defer=True),
script(src=ALPINE_URL, defer=True),
```

The plugin must load before Alpine initializes; both use `defer`, and the order in the document controls execution order.

Add the component to `app/components.py`:

```python
def help_modal():
    return div(
        **{
            "x-data": "{ open: false }",
            "x-effect": (
                "document.body.classList.toggle("
                "'modal-open', open)"
            ),
        },
    )[
        button(
            type="button",
            class_="button outline",
            **{"@click": "open = true"},
        )["How this page works"],
        div(
            class_="modal-backdrop",
            **{
                "x-show": "open",
                "x-cloak": True,
                "@click.self": "open = false",
                "@keydown.escape.window": "open = false",
            },
        )[
            div(
                class_="modal",
                role="dialog",
                **{
                    "aria-modal": "true",
                    "aria-labelledby": "help-title",
                    "x-trap": "open",
                },
            )[
                h2(id="help-title")["How this page works"],
                p[
                    "Use the navigation to move between areas. "
                    "Forms save without reloading the page."
                ],
                button(
                    type="button",
                    class_="button primary",
                    **{"@click": "open = false"},
                )["Close"],
            ],
        ],
    ]
```

Include `help_modal()` on the dashboard.

Add CSS to `app/static/css/app.css`:

```css
.modal-backdrop {
    position: fixed;
    inset: 0;
    background: rgba(0, 0, 0, 0.5);
    display: flex;
    align-items: center;
    justify-content: center;
    z-index: 100;
}
.modal {
    background: #ffffff;
    padding: 1.5rem;
    border-radius: 8px;
    max-width: 32rem;
    width: calc(100% - 2rem);
}
body.modal-open { overflow: hidden; }
```

`x-trap="open"` is supplied by the focus plugin. While the dialog is open, Tab and Shift+Tab cycle through its focusable elements; focus cannot reach the page behind it. Escape closes the dialog through the window listener. `@click.self` closes only when the backdrop itself is clicked, not when a click bubbles from inside the dialog. The `x-effect` adds or removes `modal-open` on the body, which stops the background from scrolling.

For a production dialog, the native `<dialog>` element with `showModal()` is another solid option; it provides similar focus and Escape behaviour without a plugin. The Alpine version keeps the behaviour visible and explicit, which is useful while learning.
</details>

<details>
<summary>
Verify that the modal opens and closes, and that keyboard users can interact with it appropriately.
</summary>

---

Open `/dashboard` and put the mouse aside after opening the dialog once.

1. Click **How this page works**. Expected: a dimmed backdrop covers the page and a dialog appears with the heading, text and **Close** button.
2. Expected: focus moves into the dialog automatically. If it does not, the focus plugin or `x-trap` is not working.
3. Press Tab repeatedly. Expected: focus cycles among the dialog's focusable controls and never reaches the navigation or cards behind it.
4. Press Shift+Tab. Expected: focus cycles in reverse inside the dialog.
5. Press Escape. Expected: the dialog closes and focus returns to the button that opened it.
6. Reopen the dialog and click the dimmed backdrop. Expected: it closes. Click inside the dialog's text. Expected: it does not close.
7. While the dialog is open, try to scroll the page behind it. Expected: the page does not scroll.
8. Check the Elements panel. Expected: the dialog container has `role="dialog"`, `aria-modal="true"` and an accessible name from `aria-labelledby="help-title"`.
9. Check Network throughout. Expected: no server request for opening or closing the dialog.

Common problems:

- **`x-trap` is ignored** means the focus plugin did not load or loaded after Alpine. Check the Console and script order.
- **Tab escapes to the page behind** means `x-trap` is missing or its expression is false when the dialog is open.
- **Escape does not close** means the key listener is missing or outside the component.
- **The dialog is clipped or behind other content** means z-index or a transformed ancestor is interfering.
- **Two scrollbars or the background scrolls** means the `modal-open` class is not applied.
- **Focus is lost after closing** means focus is not returned to the opener.
- **The dialog flashes on load** means `x-cloak` is missing.

Success: the dialog traps focus, closes with Escape, backdrop click or the Close button, returns focus, disables background scrolling, and makes no requests.
</details>

### Section 84: Tabs and accordions

<details>
<summary>
Explain tabs and accordions.
Describe how they organize information without displaying everything simultaneously.
</summary>

---

**Tabs** and **accordions** are two ways to organize content so that not everything is visible at once.

**Tabs** place a row of labels at the top, with one panel visible below. Selecting a different tab hides the current panel and shows another. Tabs suit parallel, alternative views of the same subject: Overview, Recent users, Settings. The panels are peers; a person usually wants one at a time.

An **accordion** is a vertical stack of headings, each of which expands or collapses its section. It suits a sequence of independent sections of different lengths, such as a list of frequently asked questions. More than one section may be open, or the design may allow only one.

Both reduce visual load. A page that shows every section at once can be overwhelming, especially on a narrow screen. Hiding content behind a label lets people choose what to read.

Accessibility matters because hidden content must remain understandable:

- Tabs use `role="tablist"`, `role="tab"` and `role="tabpanel"`. The selected tab has `aria-selected="true"` and controls its panel via `aria-controls`.
- Accordion headers are buttons with `aria-expanded="true"` or `"false"` and `aria-controls` pointing at the panel.
- Both should work with Enter and Space, and the visible state must match the announced state.
- Do not use a `div` as a tab or accordion header; use a real button.

Analogy: tabs are dividers in a binder; accordions are folded brochures stacked on a rack. Both hide information until chosen, but the navigation is different.

These are local display choices. Switching a tab or expanding a section should not ask the server. The content can be server-rendered by htpy and shipped with the page; Alpine only decides what is visible.
</details>

<details>
<summary>
Create a tab interface and an expandable accordion using Alpine.js.
</summary>

---

Add these components to `app/pages.py`.

First, a tabbed dashboard:

```python
def dashboard_tabs(rows):
    return div(**{"x-data": "{ tab: 'overview' }"})[
        div(class_="tabs", role="tablist")[
            button(
                type="button", role="tab", id="tab-overview",
                **{
                    "@click": "tab = 'overview'",
                    ":aria-selected": "tab === 'overview'",
                    "aria-controls": "panel-overview",
                },
            )["Overview"],
            button(
                type="button", role="tab", id="tab-users",
                **{
                    "@click": "tab = 'users'",
                    ":aria-selected": "tab === 'users'",
                    "aria-controls": "panel-users",
                },
            )["Recent users"],
            button(
                type="button", role="tab", id="tab-settings",
                **{
                    "@click": "tab = 'settings'",
                    ":aria-selected": "tab === 'settings'",
                    "aria-controls": "panel-settings",
                },
            )["Settings"],
        ],
        section(
            id="panel-overview", role="tabpanel",
            **{
                "aria-labelledby": "tab-overview",
                "x-show": "tab === 'overview'",
                "x-cloak": True,
            },
        )[p["A summary will appear here."]],
        section(
            id="panel-users", role="tabpanel",
            **{
                "aria-labelledby": "tab-users",
                "x-show": "tab === 'users'",
                "x-cloak": True,
            },
        )[users_table(rows)],
        section(
            id="panel-settings", role="tabpanel",
            **{
                "aria-labelledby": "tab-settings",
                "x-show": "tab === 'settings'",
                "x-cloak": True,
            },
        )[p["Account settings will appear here."]],
    ]
```

`x-data` holds the selected tab's name. Each button sets it; each panel shows only when it matches. `aria-selected` follows the same expression.

Next, an accordion for the About page:

```python
def faq_accordion():
    def item(key, question, answer):
        return div(class_="accordion-item")[
            button(
                type="button", class_="accordion-header",
                **{
                    "@click": (
                        f"open = open === '{key}' ? '' : '{key}'"
                    ),
                    ":aria-expanded": f"open === '{key}'",
                    "aria-controls": f"faq-{key}",
                },
            )[question],
            div(
                id=f"faq-{key}",
                **{
                    "x-show": f"open === '{key}'",
                    "x-cloak": True,
                },
            )[p[answer]],
        ]

    return div(
        class_="accordion",
        **{"x-data": "{ open: 'email' }"},
    )[
        item("email", "How do I change my email?",
             "Edit the user record and save the new address."),
        item("delete", "Can I delete a user?",
             "Yes, use the Delete action on the users page."),
        item("data", "Where is data stored?",
             "In the SQLite database at database/app.db."),
    ]
```

A single `open` value names the expanded section. Clicking the open section sets it to `''`, so it closes. This gives a one-at-a-time accordion; remove the ternary if you want independent sections.

Add CSS for the layout in `app/static/css/app.css`:

```css
.tabs { display: flex; gap: 0.5rem; border-bottom: 1px solid #d0d0d0; }
.tabs [role="tab"] { border-radius: 4px 4px 0 0; }
.tabs [role="tab"][aria-selected="true"] { font-weight: 700; }
.accordion-item { border-bottom: 1px solid #d0d0d0; }
.accordion-header { width: 100%; text-align: left; }
```

Call `dashboard_tabs(rows)` from the dashboard page and `faq_accordion()` from the About page. Both components use state that exists only in the browser. The content is generated by htpy and sent with the page; Alpine only changes what is visible.
</details>

<details>
<summary>
Select each tab and expand and collapse each section.
Verify that the correct content is displayed.
</summary>

---

Open `/dashboard`.

**Tabs.**

1. Expected on load: **Overview** is selected and its panel is visible; the other two panels are hidden.
2. Click **Recent users**. Expected: the user table appears, the overview disappears, and **Recent users** is marked selected. Check Network: no request.
3. Click **Settings**. Expected: only the settings panel is visible.
4. Press Tab until a tab button has focus, then press Enter or Space. Expected: the tab activates. Arrow-key navigation is not included by default; either add it or accept Tab between tabs.
5. Inspect the selected tab. Expected: `aria-selected="true"`; the other tabs should be `"false"`. Each button's `aria-controls` should match its panel's `id`.

**Accordion.** Open `/about`.

6. Expected on load: the first section, **How do I change my email?**, is open; the others are closed.
7. Click each header in turn. Expected: the clicked section opens and the previously open one closes. The heading remains visible.
8. Click the open header again. Expected: it closes, leaving all sections closed.
9. Press Tab to a header and activate it with Enter or Space. Expected: it toggles.
10. Inspect a header while its section is open. Expected: `aria-expanded="true"`; when closed, `"false"`.
11. Check Network throughout. Expected: no requests; only the initial page load appears.

Common problems:

- **All panels are visible** means Alpine is not running or `x-show` is misspelled.
- **Clicking a tab does nothing** means the buttons are outside the `x-data` element or the expression uses a name other than `tab`.
- **Two panels are visible** means the comparisons overlap or a panel's expression is too broad.
- **The accordion will not close** means the ternary/equality expression is wrong.
- **`aria-expanded` never changes** means the binding is missing or bound to a different variable.
- **Clicking a header reloads the page** means it is inside a form and lacks `type="button"`.
- **Duplicate ids** break `aria-controls` and make the wrong panel toggle; give each pair a unique key.

Success: exactly one tab panel and at most one accordion section are visible, state and ARIA attributes agree, keyboard activation works, and no server request is made.
</details>

### Section 85: Confirmation dialogs

<details>
<summary>
Explain why applications ask users to confirm destructive actions such as deleting records.
Explain the difference between showing a dialog and performing the deletion.
</summary>

---

A **destructive action** removes or overwrites something that cannot easily be recovered: deleting a user, clearing a list, replacing a saved record. Because a single misplaced click can cause permanent loss, applications ask the person to confirm before acting.

A **confirmation dialog** pauses the flow: "Delete Ada Lovelace? This cannot be undone." It offers **Cancel** and a clearly labelled destructive button such as **Delete user**. Cancel changes nothing. Confirm sends the request that performs the deletion.

The important distinction is between *showing a dialog* and *performing the deletion*. Opening the dialog is a local interface change. It must not touch the database. The request should be sent only after the person confirms. Our design uses both tools: Alpine controls whether the dialog is open and which record was chosen; HTMX sends the deletion request when the confirm form is submitted.

A few rules follow:

- Use a button for the destructive trigger, not a link. A GET request should never delete anything, because crawlers, link previews and accidental clicks can follow it.
- Name the record inside the dialog. "Delete this user?" is weaker than "Delete Ada Lovelace?"
- Put the safe action first and make it easy to reach. Escape and the backdrop should cancel.
- Do not overuse confirmations. If every action asks, people stop reading and click through.

Analogy: a clerk asking you to initial a shredding form. The conversation is not the shredding; the shredder runs after you sign.

The server must still decide whether the action is allowed and valid; a dialog is a courtesy, not a security control.
</details>

<details>
<summary>
Add a delete confirmation dialog to our records table.
Use Alpine.js to control the dialog and HTMX to send the deletion request.
</summary>

---

We will add one shared modal for the user table. Alpine tracks which record was chosen; HTMX posts the confirmed deletion.

In `app/pages.py`, wrap the table and modal in one Alpine component:

```python
def delete_modal():
    return div(
        class_="modal-backdrop",
        **{
            "x-show": "deleteOpen",
            "x-cloak": True,
            "@click.self": "deleteOpen = false",
            "@keydown.escape.window": "deleteOpen = false",
        },
    )[
        div(
            class_="modal",
            role="dialog",
            **{
                "aria-modal": "true",
                "aria-labelledby": "delete-title",
                "x-trap": "deleteOpen",
            },
        )[
            h2(id="delete-title")["Delete user"],
            p[
                "Delete ",
                strong(**{"x-text": "deleteName"}),
                "? This cannot be undone.",
            ],
            form(
                method="post",
                action="/users/delete",
                **{
                    "hx-post": "/users/delete",
                    "hx-target": "#users-panel",
                    "hx-swap": "outerHTML",
                    "@submit": "deleteOpen = false",
                },
            )[
                input(
                    type="hidden", name="user_id",
                    **{":value": "deleteId"},
                ),
                button(
                    type="button", class_="button",
                    **{"@click": "deleteOpen = false"},
                )["Cancel"],
                button(
                    type="submit", class_="button error",
                )["Delete user"],
            ],
        ],
    ]


def users_panel(rows, page=1, total_pages=1, q=""):
    content = (
        users_table(rows, allow_delete=True)
        if rows else p["No users found."]
    )
    controls = (
        pagination(page, total_pages, q)
        if total_pages > 1 else ""
    )
    return div(
        id="users-panel",
        **{
            "x-data": (
                "{ deleteOpen: false, deleteId: null, "
                "deleteName: '' }"
            )
        },
    )[
        content,
        controls,
        delete_modal(),
    ]
```

Update `user_row` and `users_table` so the Delete action appears only where it is wired to this component:

```python
def user_row(row, allow_delete=False):
    user_id = row["id"]
    actions = [
        button(
            type="button",
            class_="button small",
            **{
                "hx-get": f"/users/{user_id}/row/edit",
                "hx-target": f"#user-row-{user_id}",
                "hx-swap": "outerHTML",
            },
        )["Edit"]
    ]
    if allow_delete:
        actions.append(
            button(
                type="button",
                class_="button small error",
                **{
                    "@click": (
                        "deleteOpen = true; "
                        "deleteId = $el.dataset.id; "
                        "deleteName = $el.dataset.name"
                    ),
                    "data-id": str(user_id),
                    "data-name": row["name"],
                },
            )["Delete"]
        )
    return tr(id=f"user-row-{user_id}")[
        td[str(user_id)],
        td[row["name"]],
        td[row["email"]],
        td[str(row["created"])],
        td[actions],
    ]


def users_table(rows, allow_delete=False):
    return div(class_="table-wrapper")[
        table(class_="striped")[
            caption["Users"],
            thead[
                tr[
                    th(scope="col")["ID"],
                    th(scope="col")["Name"],
                    th(scope="col")["Email"],
                    th(scope="col")["Created"],
                    th(scope="col")["Actions"],
                ]
            ],
            tbody[[
                user_row(row, allow_delete)
                for row in rows
            ]],
        ]
    ]
```

The `users_panel` above calls `users_table(rows, allow_delete=True)`. The dashboard's read-only table keeps the default `False`, so it does not show a Delete button whose Alpine state it does not have.

Each row copies its id and name into the shared component's state. The dialog reads them. The hidden input receives `deleteId` through `:value`, and HTMX serializes it with the POST.

Add the route to `app/main.py`:

```python
@app.post("/users/delete")
def delete_user_form(user_id: Annotated[int, Form()]):
    database.delete_user(user_id)
    rows, page, total_pages = load_users(1, "")
    return HTMLResponse(
        str(pages.users_panel(rows, page, total_pages))
    )
```

The route is `POST`, not GET. It returns the refreshed panel, so the table updates in place while the modal closes. The form keeps `method` and `action` as a fallback, though a non-HTMX submission would display the bare fragment; a production version can branch on the `HX-Request` header and redirect instead.

Two details prevent mistakes. The dialog is inside `#users-panel`, so it is replaced with the panel after a deletion and its state resets; that is desirable. The record id travels in the request body rather than the URL, so the route needs no per-row form.
</details>

<details>
<summary>
Test cancelling and confirming deletion.
Verify that cancelling leaves the record unchanged and confirming removes it from SQLite.
</summary>

---

Open `/users` with at least three records.

**Cancel.**

1. Click **Delete** on one row. Expected: a modal names that user, for example **Delete Ada Lovelace?**, with **Cancel** and **Delete user**.
2. Open Network, preserve the log and clear it. Click **Cancel**. Expected: the modal closes, the row remains, Network is empty, and SQLite is unchanged.
3. Repeat, then press Escape. Expected: same result. Repeat, then click the backdrop. Expected: same result.
4. Open the dialog on one row, cancel, then open it on a different row. Expected: the name in the dialog changes to the second user. If it still shows the first, the row is not updating the shared state.

**Confirm.**

5. Click **Delete** on a row, note the user's id and the current row count, then click **Delete user**. Expected: the modal closes; that row disappears; the other rows remain; Network shows `POST /users/delete`, status 200, a `#users-panel` fragment.
6. Check SQLite:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT COUNT(*) FROM users').fetchone()[0]); c.close()"
```

Expected: the count dropped by one, and a direct query for the id returns no row.
7. Delete another record to confirm the flow repeats.

Common problems:

- **Cancel deletes the record** means Cancel is a submit button or has an HTMX delete attribute. Set `type="button"`.
- **The wrong user is deleted** means the hidden `user_id` is not updated when the dialog opens, or the row's dataset is stale.
- **Nothing is deleted** means the id is empty or not an integer; a 422 appears in the terminal or Network.
- **The modal stays open after confirming** means `deleteOpen` is not reset; the `@submit` handler or the panel swap is missing.
- **The table does not refresh** means `hx-target` or `hx-swap` is wrong.
- **A GET request deletes** means the route or link uses GET; destructive actions must be POST.

Success: cancelling leaves both the page and SQLite untouched, confirming removes exactly the named record, and the refreshed panel appears without a page reload.
</details>

### Section 86: Browser-side state

<details>
<summary>
Explain what application state means.
Distinguish between temporary browser state, information on the server and permanent database information.
</summary>

---

**Application state** is any information that affects what the interface shows or does at a given moment. Not all state is equal; the useful distinction is where it lives and how long it should last.

**Temporary browser state** exists only in the current tab. Examples: a dropdown is open, a modal is visible, the selected tab is Settings, a help panel is expanded, a form field currently contains text. It is created by Alpine, lasts until the page reloads (or until the element is replaced), and matters only to this person on this screen. It does not need to be shared, validated or stored.

**Server-side information** is what FastAPI knows or can compute for a request: the current records, the result of a query, configuration values, validation rules. It exists outside the browser and may be used by many people.

**Permanent database information** is stored in SQLite and survives restarts: the `users` table, ids, names, emails and creation times. It is the durable record of the application. Losing it is a real loss, so writes need validation, transactions and backups.

Reasons not to save a panel's open/closed state to SQLite: it changes many times per minute, it is worthless to other users, it would create a database write for every click, and a row of interface preferences would outlive the page that used them. The browser is the right home.

Analogy: a sticky note on your desk (temporary), a whiteboard in the office (shared, still temporary), and a filing cabinet (permanent). Putting a sticky note in the filing cabinet is not wrong, but it is a lot of ceremony for something you will throw away.

Choose the lightest home that meets the need.
</details>

<details>
<summary>
Create a small Alpine.js component that remembers whether a panel is open.
Explain why this temporary state does not need to be saved to SQLite.
</summary>

---

We will add a help panel whose open state lives only in Alpine.

In `app/components.py`:

```python
def help_panel():
    return div(
        class_="card",
        **{"x-data": "{ open: false }"},
    )[
        button(
            type="button",
            class_="button outline",
            **{
                "@click": "open = !open",
                ":aria-expanded": "open",
                "aria-controls": "help-panel-body",
            },
        )[
            span(**{
                "x-text": "open ? 'Hide tips' : 'Show tips'"
            }),
        ],
        div(
            id="help-panel-body",
            **{"x-show": "open", "x-cloak": True},
        )[
            p["Use search to filter by name or email."],
            p["Edit a row directly in the table; it saves there."],
            p["Use the pagination links for larger lists."],
        ],
    ]
```

Include `components.help_panel()` on the users page below the heading.

How it works:

- `x-data` creates `open` with the value `false`. It lives in the browser's memory for as long as this element exists.
- Clicking the button flips it. The panel shows or hides; the button label changes through `x-text`.
- `aria-expanded` and `aria-controls` keep the control understandable to assistive technology.
- No route, database function or HTMX attribute is involved. Opening the tips does not tell the server anything.

Why not store this in SQLite? The value is useful only to this person on this page for a few seconds. Saving it would add a write for every click, create a row per user per panel, and raise questions about stale preferences and privacy. The database is for shared, durable facts about users, not for whether a help box is open.

If you want the panel to remember its state across reloads for this browser, use `localStorage`, which is still browser-side:

```python
**{
    "x-data": "{ open: localStorage.getItem('tips') === 'true' }",
    "x-effect": "localStorage.setItem('tips', open)",
}
```

That is optional. It survives reloads but remains local to one browser and never reaches FastAPI. If it disappears, nothing important is lost.

The general rule: if losing the value on refresh would not harm the person or the data, keep it in the browser.
</details>

<details>
<summary>
Interact with the component and verify that its display changes without sending a server request.
</summary>

---

Open `/users`.

1. Open Network, preserve the log and clear it.
2. Click **Show tips**. Expected: the tips appear and the button label changes to **Hide tips**. Network gains no entries.
3. Click **Hide tips**. Expected: the panel disappears. Network is still empty.
4. Open the panel again and leave it open. Reload the page. Expected with the in-memory version: the panel is closed and the label reads **Show tips**. The state reset with the document.
5. If you added the optional `localStorage` lines, reload again. Expected: the panel remains open. This is still browser state; check Network and the terminal: no request, and SQLite is unchanged.
6. Check SQLite before and after:

```bash
python -c "import sqlite3; c=sqlite3.connect('database/app.db'); print(c.execute('SELECT COUNT(*) FROM users').fetchone()[0]); c.close()"
```

Expected: the same count. Toggling a help panel must not touch the users table.
7. Check the terminal. Expected: no new request lines while toggling.
8. Inspect the button. Expected: `aria-expanded` matches the visible state.
9. Open the panel in two tabs. Expected with memory state: they are independent. With `localStorage`, a reload in the second tab may pick up the stored value, but an open tab does not update automatically. Neither is a server concern.

Common problems:

- **A request is sent when toggling** means the button is inside a form and defaults to submit, or it was given an HTMX attribute by mistake.
- **The panel does not change** means Alpine is not loaded, the `x-data` scope is wrong, or `x-show` is misspelled.
- **The state is shared by every panel on the page** means they are inside one `x-data` scope; give each its own.
- **The value survives reload unexpectedly** means `localStorage` from an earlier version is still set; clear site data.
- **SQLite contains a new row or changed value** means the component is sending data to the server when it should not.

Success: the panel toggles with no network request, no database change, and an initial state you can explain.
</details>

### Section 87: Improve frontend interactions

<details>
<summary>
Review the types of interactions appropriate for Alpine.js.
Explain why simple browser interactions should not automatically involve the server.
</summary>

---

Not every interaction deserves a server request. Alpine is appropriate when the result is **local, immediate and temporary**:

- Showing or hiding a menu, modal, tab, tooltip or help panel.
- Tracking which record is selected for a confirmation.
- Updating a character counter, a live preview or a client-side filter.
- Managing focus, keyboard shortcuts and disabled states.
- Adding a small amount of progressive disclosure so a page is easier to scan.

These interactions share three properties: the data is already in the browser, no one else needs to know the result, and losing it on refresh is harmless. A round trip would add latency, a failure mode and server load for no benefit.

Use the server when the interaction changes shared or durable data, needs validation that only the server can perform, depends on other users or records, or must be visible after a reload. Creating a user, deleting a record, searching current data and enforcing uniqueness all belong to FastAPI.

A useful test is to ask: "If this state vanished when I pressed refresh, would anything important be lost?" If no, Alpine. "Would another person or another device need to see it?" If yes, the server.

Analogy: you do not telephone the electricity company to switch on a lamp. You also do not flip a switch to change the building's wiring.

Restraint matters. Alpine makes it easy to add behaviour, which makes it easy to add unnecessary behaviour. A menu that opens on click is an improvement; a menu that animates, remembers scroll position and tracks usage is probably not worth the complexity.

Keep the interaction list short, test each one, and remove anything that does not solve a real usability problem.
</details>

<details>
<summary>
Review our application and improve dropdowns, dialogs and small interface interactions.
Only add Alpine.js where it genuinely improves usability.
</summary>

---

Review the application with the question above. The existing dropdown, modal, tabs and help panel are appropriate: they are local visibility states. Two further improvements are worth making; the rest should be left alone.

**1. Make navigation usable on a narrow screen.** In `app/components.py`, add a link helper and wrap the navigation in an Alpine component:

```python
def nav_links(current=""):
    def link(href, text):
        attrs = (
            {"aria-current": "page"} if href == current else {}
        )
        return a(href=href, **attrs)[text]

    return [
        link("/", "Home"),
        link("/dashboard", "Dashboard"),
        link("/users", "Records"),
        link("/users/new", "Add user"),
    ]


def navigation(current=""):
    return div(
        **{
            "x-data": "{ menu: false }",
            "@click.outside": "menu = false",
            "@keydown.escape.window": "menu = false",
        },
    )[
        nav(class_="nav")[
            div(class_="nav-left")[
                a(class_="brand", href="/")["Webonomicon"],
                button(
                    type="button",
                    class_="nav-toggle",
                    **{
                        "@click": "menu = !menu",
                        ":aria-expanded": "menu",
                        "aria-controls": "main-menu",
                    },
                )["Menu"],
                div(
                    id="main-menu",
                    class_="nav-links",
                    **{":class": "{ 'is-open': menu }"},
                )[nav_links(current)],
            ],
            div(class_="nav-right")[
                account_menu(),
            ],
        ],
    ]
```

Add CSS:

```css
.nav-toggle { display: none; }
.nav-links { display: flex; gap: 1rem; }
@media (max-width: 40rem) {
    .nav-toggle { display: inline-block; }
    .nav-links { display: none; flex-direction: column; }
    .nav-links.is-open { display: flex; }
}
```

The toggle exists only on small screens. On desktop the links are always visible, because CSS hides them only inside the media query. Alpine tracks the state and the `is-open` class; it does not decide desktop layout.

**2. Add a character counter to the name field.** In `registration_form`:

```python
div(
    class_="field",
    **{"x-data": "{ count: 0 }"},
)[
    label(for_="name")["Name"],
    input(
        type="text", id="name", name="name",
        maxlength=60,
        **{"@input": "count = $event.target.value.length"},
    ),
    p(class_="help", **{"x-text": "count + ' / 60'"})["0 / 60"],
]
```

This gives immediate feedback and costs no request.

What not to add: client-side validation that replaces server validation, an Alpine fetch call for data that HTMX should request, or animations on every element. The existing interactions already cover the real needs.
</details>

<details>
<summary>
Test each interaction and verify that unnecessary server requests are not being made.
</summary>

---

Test each interaction with the Network tab open, preserving the log, so you can separate local behaviour from server communication.

1. Clear the Network log.
2. Open and close the account dropdown several times. Expected: zero requests.
3. Open the help modal, tab through it, close with Escape. Expected: zero requests.
4. Switch every dashboard tab. Expected: zero requests.
5. Expand and collapse every accordion section. Expected: zero requests.
6. Show and hide the help panel. Expected: zero requests.
7. On a narrow window, open and close the mobile menu. Expected: zero requests.
8. Type in the name field and watch the counter change. Expected: zero requests.
9. Now submit the registration form. Expected: exactly one `POST /users`, with `HX-Request: true`, and a `#registration-area` fragment in the response.
10. Search for a name. Expected: one debounced `GET /users/panel` per pause, not one per keystroke.
11. Move between pages. Expected: normal GET requests for full documents; navigation is not converted to AJAX.
12. Check the terminal. Expected: request lines only for steps 9 and 10 and normal page loads; no lines for steps 2 through 8.

Use the Network filter to isolate `Fetch/XHR`; document requests appear under `Doc`, which makes the distinction easier to see.

Common problems:

- **A request appears when a menu opens** means the trigger is an anchor with an `href` that navigates, or a button inside a form. Use `type="button"`.
- **A request appears on every keystroke** means the search delay is missing.
- **A local interaction does nothing** means Alpine is not loaded or the component scope is wrong; check the Console.
- **A form sends multiple requests** means a double click or duplicate handler; add `hx-disabled-elt`.
- **Page navigation now sends an AJAX request** means an `hx-boost` or another HTMX attribute was added to the nav by mistake. Remove it; normal navigation should stay normal.

Success: local interactions produce no network traffic, server interactions produce exactly the expected requests, and you can point to the boundary in each case.
</details>

### Section 88: Understand frontend responsibilities

<details>
<summary>
Explain the responsibilities of HTML, htpy, Chota, HTMX and Alpine.js.
Give examples of when each should be used.
</summary>

---

- **HTML** provides structure, content and meaning. Elements such as `header`, `nav`, `main`, `table`, `form`, `label` and `button` tell the browser and assistive technology what each part is. HTML is also where accessible names, heading order and native keyboard behaviour come from. Example: a real `<button>` for an action, a real `<a href>` for navigation.
- **htpy** generates that HTML on the server from Python. It builds elements, nests them, sets attributes, loops over database rows and escapes values. Example: `users_table(rows)` turns rows into a `<table>`; `layout(...)` wraps a page.
- **Chota** provides appearance through CSS classes. It styles headings, forms, buttons, tables, navigation and grids. Example: `class_="button primary"` makes a button look like a primary action.
- **HTMX** communicates with the server from HTML attributes. It sends GET or POST requests, receives HTML fragments and swaps them into targets. Example: a search input with `hx-get="/users/panel"`; a form with `hx-post="/users"`.
- **Alpine.js** manages local browser behaviour. It opens menus and modals, switches tabs, tracks temporary selections and keeps ARIA state in sync. It does not query the database or save records. Example: `x-data="{ open: false }"` with `@click="open = !open"`.

A typical form crosses all five: htpy generates the HTML form; Chota styles it; HTMX submits it; FastAPI validates and saves; Alpine might only manage a modal or a character counter around it.

Analogy: a building. HTML is the frame and room labels; htpy is the prefabrication yard that produces the walls; Chota is the paint and finish; HTMX is the plumbing and delivery hatch to the supplier; Alpine is the light switches inside the rooms.

If two technologies do the same job, remove one.
</details>

<details>
<summary>
Review the frontend code and organize it according to these responsibilities.
Avoid duplicating functionality.
</summary>

---

Audit the code with these searches and rules.

**1. `app/static/js/`.** Search for custom code:

```bash
grep -rn "addEventListener\|fetch(\|querySelector" app/static/js app 2>/dev/null
```

Expected: no application JavaScript beyond the library URLs in `layout`. If a script toggles a menu, replace it with Alpine directives. If a script fetches data, replace it with an HTMX attribute and a server fragment. Delete empty or duplicated files; the folder may contain only the libraries if you self-host them, or nothing if you use the CDN.

**2. htpy markup.** Search for inline behaviour and styling:

```bash
grep -rn "onclick=\|onchange=\|style=" app
```

Expected: no inline event handlers. Inline styles should be only those Chota cannot express; move them to `app/static/css/app.css` with a class.

**3. Alpine.** Search for server URLs inside Alpine expressions. Review each match: Alpine should not request data; that is HTMX's job. `x-data` values should be local UI state.

**4. HTMX.** Review each `hx-` attribute. If it only toggles visibility and requests nothing, it should probably be Alpine. If it fetches the same fragment from two places, consolidate the endpoint.

**5. Components.** Move repeated markup into `app/components.py`. For example:

```python
def dropdown(label, items):
    return div(
        class_="dropdown",
        **{
            "x-data": "{ open: false }",
            "@click.outside": "open = false",
        },
    )[
        button(
            type="button",
            class_="button",
            **{
                "@click": "open = !open",
                ":aria-expanded": "open",
            },
        )[label],
        div(
            class_="dropdown-menu",
            **{"x-show": "open", "x-cloak": True},
        )[items],
    ]
```

Use one dropdown component in the navigation instead of copying the markup.

**Boundaries to enforce:**

- `app/main.py` routes handle HTTP, validate input and call database functions. They do not assemble HTML strings.
- `app/pages.py` composes full pages and fragments with htpy.
- `app/components.py` holds reusable markup.
- `app/database.py` (and `app/queries.py` if you split query builders out) owns SQL and PyPika.
- `app/static/css/app.css` owns the few rules Chota lacks.
- `app/static/js/` owns no custom behaviour.

After the audit, run the application and confirm no interaction regressed. Removing duplicated behaviour is a success even when the page looks identical.
</details>

<details>
<summary>
Demonstrate that a typical form submission uses HTMX, a dropdown uses Alpine.js and the HTML is generated by htpy.
</summary>

---

Demonstrate the three boundaries on the running application.

**HTML generated by htpy.**

1. Open `/users/new` and choose **View Page Source**. Expected: real semantic elements — `<form>`, `<label for="name">`, `<input id="name" name="name">`, `<button type="submit">` — with values escaped.
2. Inspect the project. Expected: no template files and no Jinja2 dependency. `app/pages.py` contains the `form(...)` and `input(...)` expressions that produced the source. htpy ran on the server; the browser only received its output.

**Dropdown uses Alpine, no request.**

3. Open Network, preserve the log and clear it. Open and close the account dropdown. Expected: the menu opens and closes, `aria-expanded` changes, and no request appears.
4. Inspect the dropdown. Expected: `x-data`, `x-show` and `@click` attributes in the DOM. Alpine is changing `style` and ARIA attributes locally.

**Form submission uses HTMX.**

5. With the Network log still clear, submit a valid registration form. Expected: exactly one `POST /users`, status 200, request header `HX-Request: true`.
6. Open the response. Expected: a fragment beginning with `<div id="registration-area">`, not a full document. The header, navigation and footer are not resent.
7. Expected: the page does not navigate; the address bar is unchanged; the new user appears in the list.
8. In the terminal, expected one `POST /users` line.

**No duplication.**

9. View Source. Expected: one HTMX script, one Alpine focus-plugin script and one Alpine core script; no inline `onclick`; no custom fetch script.
10. Search the code for a second implementation of the dropdown or form; expected: one component definition and call sites, not copies.
11. Confirm the dropdown does not send a request and the form is not toggled by Alpine.

Common problems:

- **The form performs a full reload** means HTMX is absent or the form lacks `hx-post`; the browser used `method`/`action`.
- **The form response is a whole page** means the route returned `layout(...)` instead of the panel fragment.
- **The dropdown sends a request** means its entries are HTMX links or the trigger is inside a form. Opening should be pure Alpine.
- **The dropdown does not open** means Alpine is not loaded or the expression has an error.
- **Both Alpine and HTMX control the same element** means duplicated behaviour; choose one owner.

Success: you can point to the same form and say which technology produced its HTML, which sends its request, which styles it, and which part (if any) is local state.
</details>

### Section 89: Complete the interactive application

<details>
<summary>
Review how all the frontend technologies work together.
Explain the complete flow from browser interaction to server response.
</summary>

---

The complete application combines five technologies, and every interaction follows a predictable path.

**Initial page load.** The browser sends `GET /users`. FastAPI matches the route, calls `app/database.py` (using PyPika and sqlite3) to read the rows, and passes plain Python values to `app/pages.py`. htpy builds the page: `layout` wraps the content and adds the Chota stylesheet, the HTMX script, the Alpine focus plugin and the Alpine core script. The browser receives one HTML document, then loads the stylesheet and the three scripts.

**Local interaction.** The person opens the account dropdown. Alpine flips a boolean and changes `display` and `aria-expanded`. No request is sent. The server does not know or care.

**Server interaction.** The person types in the search box. HTMX debounces the input and sends `GET /users/panel?q=ada`. FastAPI parses `q`, queries SQLite with a bound parameter, and htpy renders only the results panel. HTMX swaps that fragment into `#users-panel`, leaving the header, search box and scripts untouched.

**Write interaction.** The person submits the registration form. HTMX serializes the fields and sends `POST /users`. FastAPI validates with Pydantic, writes with sqlite3, catches uniqueness errors, and returns either the updated panel or a form with messages. The browser does not navigate.

**Destructive interaction.** The person clicks Delete. Alpine opens a modal and records the selected id. Confirming submits an HTMX POST. FastAPI deletes the row and returns a fresh panel; the modal closes. Cancel would send nothing.

The pattern is always the same: the browser asks, the server decides and returns HTML, and the browser places it. Alpine never replaces the server; HTMX never holds business state. This division is what makes the application predictable and testable.
</details>

<details>
<summary>
Complete the application's interactive features.
Ensure forms, search, pagination, editing, menus and dialogs work together.
</summary>

---

Bring the pieces together in one users page. The stable ids are the contract: every fragment endpoint returns markup with the same ids, and every trigger targets them.

In `app/pages.py`:

```python
def users_page(rows, page, total_pages, q=""):
    return layout("Users", [
        h2["Users"],
        components.help_panel(),
        div(
            **{
                "x-data": (
                    "{ deleteOpen: false, deleteId: null, "
                    "deleteName: '' }"
                )
            }
        )[
            search_box(q),
            div(
                id="users-panel",
                **{"aria-live": "polite"},
            )[
                users_table(rows, allow_delete=True),
                pagination(page, total_pages, q),
            ],
            delete_modal(),
        ],
    ], current="/users")
```

`users_panel(rows, page, total_pages, q)` returns only the inner `#users-panel` for fragments. Move `delete_modal()` out of `users_panel` and render it only from `users_page`, as shown; a fragment response must not contain a second copy of the modal. The Alpine component now wraps the panel and the modal, so the modal's state survives panel swaps.

Keep every endpoint consistent:

| Method | Path | Trigger | Returns |
|---|---|---|---|
| GET | `/users` | page load | full page |
| GET | `/users/panel?page=&q=` | search, pagination, refresh | `#users-panel` |
| GET | `/users/{id}/row/edit` | Edit | `<tr id="user-row-{id}">` |
| POST | `/users/{id}/row` | Save | `<tr>` |
| GET | `/users/{id}/row` | Cancel | `<tr>` |
| POST | `/users/delete` | modal confirm | `#users-panel` |
| POST | `/users` | registration | `#registration-area` |

All write routes validate on the server and return 200 with HTML even when the input is invalid, because HTMX does not swap error responses by default. Search, pagination, delete and refresh all return the same panel; inline edit deliberately returns one row.

After an HTMX swap, both libraries process the new content: HTMX handles any new `hx-` attributes, and Alpine initializes any new `x-` attributes. That is why a swapped panel can still contain working menus or modals. Keep returned fragments free of `<script>` tags; the libraries are loaded once in the layout.

The registration page remains separate, with its own `#registration-area`. Its current-users list should use `users_table(rows)` rather than the interactive `users_panel`, so it does not offer delete actions without the modal. The dashboard still composes `dashboard_tabs` and `help_modal`, and the users page owns the list interactions, the modal and the Alpine state.
</details>

<details>
<summary>
Run a complete interactive application test.
Identify any unfinished or broken functionality before moving on.
</summary>

---

Run this end-to-end test from a database with 25 users. Keep Network, the terminal and SQLite open beside the browser. Remember that the test itself adds and removes records, so the count changes as you go.

**Pages.**

1. Visit `/`, `/about`, `/dashboard`, `/users`, `/users/new`. Expected: 200, consistent navigation, no Console errors.

**Create and validate.**

2. Add a valid user. Expected: panel updates, row appears, database count +1, one `POST /users` 200.
3. Submit an empty name, then a bad email, then a duplicate email. Expected: field messages, values preserved, count unchanged, no 500.

**Search and pagination.**

4. Search a full name, a partial name, an email fragment, nonsense. Expected: correct filtering, then **No matching users.** for nonsense.
5. Type quickly. Expected: one debounced request after the pause.
6. Clear the search and move through all pages. Expected: every row appears exactly once across the pages, boundaries are disabled at the ends, and `q` is preserved when searching.
7. Visit `/users?page=999`. Expected: the last valid page.

**Inline editing.**

8. Edit a row. Expected: only that row becomes a form. Save. Expected: row updates, database changes, 200, one `<tr>` response.
9. Edit and cancel. Expected: no change. Submit a duplicate email. Expected: edit row with a message, no write.

**Menus and dialogs.**

10. Open and close the account dropdown by click, keyboard and Escape. Expected: no network requests.
11. Open the delete dialog on row A, cancel. Expected: unchanged, no request. Repeat on row B; expected: dialog names row B.
12. Confirm deletion. Expected: only that row disappears, database count -1, panel refreshes, modal closes.

**Tabs, accordion, help panel.**

13. Switch every tab and expand/collapse every accordion section. Expected: correct content, ARIA state matches, no requests.
14. Toggle the help panel. Expected: no requests, no database change.

**Integrity checks.**

15. Filter Network to `Fetch/XHR`. Expected: one request per HTMX action and none per Alpine action; each HTML response is a fragment, not a document.
16. Check the Console. Expected: no errors. Check the terminal. Expected: no 500s and no unexpected redirects.
17. Restart the server and reload. Expected: all writes persist.

Common failures and diagnosis:

- **Full page reload** means HTMX did not intercept; check the attribute and library load.
- **Nothing swaps** means a 4xx/5xx response, a missing target, or a full-page response.
- **Wrong row updates** means a duplicated or stale id.
- **State resets unexpectedly** means the Alpine component was inside the swapped target.
- **Database and page disagree** means the route rendered before the commit, used a different path, or skipped `commit()`.
- **Unnecessary requests** mean Alpine markup was given HTMX attributes, or a button defaults to submit.

Success: every feature works individually and together, local actions make no requests, server actions return fragments, data persists, and the Console and terminal are clean.
</details>

### Section 90: Accessibility and focus management lab

<details>
<summary>
Explain keyboard navigation, focus, screen readers, focus trapping and restoration, and live regions.
Explain why an HTMX swap can lose focus and why a modal must return focus to its trigger.
</summary>

---

Accessibility for keyboard and screen-reader users rests on a few connected ideas.

**Keyboard navigation.** Tab moves focus forward through focusable elements in document order; Shift+Tab moves backward. Enter follows links and submits forms; Space activates buttons and toggles checkboxes. Escape closes menus, dialogs and other temporary surfaces. A page is keyboard-operable when every action can be reached and triggered this way, and when focus is always visible.

**Focus** is the element that will receive keyboard input. It is not the same as mouse hover or the browser's scroll position. Only certain elements are focusable by default: links with `href`, buttons, inputs, selects, textareas and anything with `tabindex`. `document.activeElement` reports the current target. Moving focus deliberately with `.focus()` is how a script hands control to a new region.

**Screen readers** walk the same structure without a mouse. They announce an element's role, accessible name and state: "button, Delete user, collapsed." Some reading modes follow focus; others browse the whole page. An element that looks like a control but is built from a `div` has no role and cannot be operated. ARIA attributes describe what the markup cannot; they never add behaviour.

**Focus trapping and restoration.** A modal dialog must keep Tab and Shift+Tab inside it while it is open; otherwise focus wanders behind the backdrop into controls the person cannot see. When the dialog closes, focus must return to the control that opened it. Without restoration, focus falls to the top of the document and a keyboard user loses their place; a screen-reader user loses the context that the dialog was about.

**Live regions** announce changes without moving focus. `role="status"` or `aria-live="polite"` waits for a pause and reads the new text; `aria-live="assertive"` or `role="alert"` interrupts. The region must exist in the page before its content changes, must not be `display: none`, and should change only with a short, useful message.

**Why an HTMX swap loses focus.** HTMX replaces the target's DOM with the server's HTML. If the focused element was inside that target — a search box, an inline-edit field or a Save button — the old element is destroyed. The browser moves focus to the document body, so the next Tab starts at the top and the screen reader's position resets. The fix is to avoid swapping the focused element, or to restore focus deliberately after the swap. A modal closing is the same problem in miniature: its buttons disappear, so the opener must receive focus explicitly. Focus is state, and any operation that removes the focused node must put it somewhere sensible.
</details>

<details>
<summary>
Audit our forms, navigation, dropdown, modal, tabs and HTMX updates.
Add a skip link, visible focus, focus trap and focus return for the Alpine modal, and live-region announcements for search, pagination and inline editing.
</summary>

---

Audit first. The table records what each surface does now and what this lab changes.

| Area | Finding | Change |
|---|---|---|
| Forms | Labels exist, but error text is not connected to its field. | Add `aria-describedby` and `aria-invalid`. |
| Navigation | The skip link exists, but the main target is not focusable, so Enter scrolls without moving focus. | Add `tabindex="-1"` to `main`. |
| Dropdown | The trigger has `aria-expanded`, `aria-controls` and Escape returns focus. | No change; verify it in the test pass. |
| Modal | `role="dialog"` and `x-trap` are present, but focus return depends on the plugin remembering the opener. | Keep the trap and restore the opener explicitly. |
| Tabs | `aria-selected` is bound, but every tab is in the Tab order and arrow keys do nothing. | Add roving `tabindex` and Left/Right arrows. |
| HTMX | `#users-panel` carries `aria-live="polite"`, so each search or page change announces the whole table. Inline-edit swaps destroy the focused control. | Move messages to one small status region and restore focus after swaps that consumed it. |

**Skip link and visible focus.** Make the target focusable and keep a strong ring:

```python
a(href="#main-content", class_="skip-link")["Skip to main content"],
header[ ... ],
main(id="main-content", tabindex="-1")[ ... ],
```

```css
.skip-link {
    position: absolute;
    left: -9999px;
    top: 0;
    background: #ffffff;
    padding: 0.75rem 1rem;
    z-index: 200;
}
.skip-link:focus {
    left: 0;
}
:focus-visible {
    outline: 3px solid #14854f;
    outline-offset: 2px;
}
```

`tabindex="-1"` makes `main` focusable by script without adding it to the Tab order, so the skip link can move focus there. The link is off-screen until focused, then appears at the top-left. `:focus-visible` restores a ring wherever Chota's reset is too faint.

**Modal trap and return.**

```python
def delete_modal(user):
    return div(**{"x-data": "{ open: false, trigger: null }"})[
        button(
            type="button",
            class_="button outline",
            **{
                "aria-haspopup": "dialog",
                "@click": "trigger = $event.currentTarget; open = true",
            },
        )["Delete"],
        div(
            class_="modal-backdrop",
            **{
                "x-show": "open",
                "x-cloak": True,
                "x-trap.noscroll": "open",
                "x-effect": "open || (trigger && trigger.focus())",
                "@keydown.escape.window": "open = false",
                "@click.self": "open = false",
            },
        )[
            div(
                role="dialog",
                **{
                    "aria-modal": "true",
                    "aria-labelledby": "delete-title",
                    "aria-describedby": "delete-text",
                },
            )[
                h2(id="delete-title")[f"Delete {user['name']}?"],
                p(id="delete-text")["This cannot be undone."],
                button(
                    type="button",
                    class_="button",
                    **{"@click": "open = false"},
                )["Cancel"],
                button(
                    type="button",
                    class_="button primary",
                    **{
                        "hx-post": "/users/delete",
                        "hx-vals": f'{{"user_id": {user["id"]}}}',
                        "hx-target": "#users-panel",
                        "hx-swap": "outerHTML",
                        "@click": "open = false",
                    },
                )["Delete user"],
            ],
        ],
    ]
```

`x-trap.noscroll="open"` confines Tab to the dialog and stops background scrolling; the focus plugin moves focus into the dialog. The component records the button that opened it, and the `x-effect` returns focus there when `open` becomes false. The heading supplies the dialog's accessible name through `aria-labelledby`.

**Tabs.** Give each tab a ref, keep only the selected tab in the Tab order, and move with arrows:

```python
button(
    type="button",
    role="tab",
    id="tab-overview",
    **{
        "x-ref": "tabOverview",
        "aria-controls": "panel-overview",
        ":aria-selected": "tab === 'overview'",
        ":tabindex": "tab === 'overview' ? 0 : -1",
        "@click": "tab = 'overview'",
        "@keydown.arrow-right.prevent": "tab = 'users'; $refs.tabUsers.focus()",
        "@keydown.arrow-left.prevent": "tab = 'settings'; $refs.tabSettings.focus()",
    },
)["Overview"],
```

Repeat on each tab, pointing the arrows at the next and previous refs. Roving `tabindex` means Tab enters the tab list once, at the selected tab; Left and Right move and select.

**Forms.** Connect each error to its field:

```python
def field(name, label_text, value, error=None, input_type="text"):
    attributes = {
        "type": input_type,
        "id": name,
        "name": name,
        "value": value,
        "aria-invalid": "true" if error else "false",
    }
    if error:
        attributes["aria-describedby"] = f"{name}-error"
    return div(class_="field")[
        label(for_=name)[label_text],
        input(**attributes),
        p(id=f"{name}-error", class_="field-error")[error or ""],
    ]
```

`aria-invalid` announces the field's state, and `aria-describedby` makes the error part of its accessible description.

**Live-region announcements.** Put one small region in the layout:

```python
div(
    id="announcer",
    role="status",
    class_="visually-hidden",
    **{"aria-live": "polite", "aria-atomic": "true"},
)[""],
```

Add a server-rendered out-of-band update. HTMX processes an element carrying `hx-swap-oob` anywhere in the response and swaps it into the element with the matching id:

```python
def announcement(message):
    return div(
        id="announcer",
        role="status",
        class_="visually-hidden",
        **{
            "aria-live": "polite",
            "aria-atomic": "true",
            "hx-swap-oob": "innerHTML",
        },
    )[message]
```

Include it after the normal fragment. Search and pagination return the panel plus a message; inline editing returns the row plus a message:

```python
@app.get("/users/panel")
def users_panel_fragment(page: int = 1, q: str = ""):
    rows, page, total_pages = load_users(page, q)
    message = f"{len(rows)} users on page {page} of {total_pages}."
    return HTMLResponse(
        str(pages.users_panel(rows, page, total_pages, q))
        + str(pages.announcement(message))
    )


@app.post("/users/{user_id}/row")
def save_user_row(user_id: int, name: str = Form(...), email: str = Form(...)):
    database.update_user(user_id, name, email)
    row = database.get_user_by_id(user_id)
    return HTMLResponse(
        str(pages.user_row(row))
        + str(pages.announcement(f"{name} updated."))
    )
```

The cancel route returns `"Edit cancelled."` the same way. Remove `aria-live` from `#users-panel`; otherwise the table and the message are both announced and the table is read row by row after every search. The small region must be visually hidden, not `display: none`:

```css
.visually-hidden {
    position: absolute;
    width: 1px;
    height: 1px;
    padding: 0;
    margin: -1px;
    overflow: hidden;
    clip: rect(0, 0, 0, 0);
    white-space: nowrap;
    border: 0;
}
```

**Restore focus after swaps.** Add `app/static/js/app.js` and load it with `defer` after HTMX:

```javascript
let restoreTarget = null;

document.body.addEventListener("htmx:beforeSwap", (event) => {
  if (event.detail.target.contains(document.activeElement)) {
    restoreTarget = event.detail.target.id;
  }
});

document.body.addEventListener("htmx:beforeRequest", (event) => {
  if (event.detail.elt.closest("[role='dialog']")) {
    restoreTarget = event.detail.target.id;
  }
});

document.body.addEventListener("htmx:afterSwap", () => {
  if (!restoreTarget) return;
  const target = document.getElementById(restoreTarget);
  restoreTarget = null;
  if (!target) return;
  const next =
    target.querySelector("[data-focus]") ||
    target.querySelector(
      "button, a[href], input, select, textarea, [tabindex]:not([tabindex='-1'])"
    );
  if (next) next.focus();
});
```

The search box sits outside `#users-panel`, so typing keeps focus there and no restoration runs. Pagination, inline edit and save replace the focused element, so focus moves to a sensible control in the new content. A request sent from inside a dialog also needs this: confirming a deletion replaces the panel that holds the opener, so the request listener marks the target before the swap. For the paginated panel, mark the result heading as the destination:

```python
p(id="users-heading", tabindex="-1", **{"data-focus": True})[
    f"Users ({total})"
],
```

A screen reader then reads the result summary rather than landing on an arbitrary row action.
</details>

<details>
<summary>
Test keyboard-only and with a screen reader.
Check tab order, focus after HTMX swaps, Escape closing the modal, and that status messages are announced; list common failures and fixes.
</summary>

---

Test in two passes: keyboard only, then with a screen reader such as VoiceOver on macOS or NVDA on Windows. Use Chrome or Firefox for the keyboard pass and the screen reader's supported browser for the second.

**Keyboard-only.**

1. Load `/users`, click the address bar and press Tab once. Expected: **Skip to main content** appears at the top-left with a strong ring. If it never appears, it is hidden with `display: none` or is not the first focusable element.
2. Press Enter. Expected: focus moves to the main region, and the next Tab reaches the search field, not the navigation. If focus stays on the skip link, `main` lacks `tabindex="-1"` or the target id is wrong.
3. Continue tabbing. Expected: document order, with a visible ring on every stop. If controls are skipped, look for `tabindex="-1"`, `visibility: hidden` or an ancestor with `display: none`.
4. Focus the search box and type `ada`. Expected: rows update and the search box keeps focus. If focus drops to the body, the input is inside the swapped target.
5. Tab to a row's **Edit** button and press Enter. Expected: the row becomes a form and focus enters its first field. Press Enter on **Save**. Expected: the row returns to display and focus lands on that row's **Edit** button. If focus is lost, the restoration listener is missing or `htmx:beforeSwap` did not see the focused element.
6. Open the account dropdown with Enter. Expected: `aria-expanded` becomes true, Tab enters the menu, Escape closes it and focus returns to **Account**.
7. Open a delete dialog. Expected: focus moves inside, Tab cycles between **Cancel** and **Delete user** without reaching the page behind, Escape closes, and focus returns to the **Delete** button that opened it. If Tab escapes, `x-trap` is not active; if focus lands on the body, the trigger was not recorded.
8. Paginate with the keyboard. Expected: the page amount changes, focus lands on the result heading, and the status region announces the page. If focus is lost, the pager links were swapped without restoration.

**Screen reader.**

9. Turn the screen reader on and reload. Expected: the skip link and navigation are announced as links, the table as a table with column headers, and the search box as an edit field with the name **Search users**.
10. Search. Expected: one short announcement such as **3 users on page 1 of 1.**, not a reading of every row. If the whole table is read, `aria-live` is still on the panel or the message region is too large.
11. Paginate. Expected: **10 users on page 2 of 3.** Inline-edit a record and save. Expected: **Ada Lovelace updated.** If nothing is announced, the region was created with the content instead of existing beforehand, is `display: none`, or was updated in the same frame as the swap.
12. Open the dialog. Expected: **dialog, Delete Ada Lovelace?** and a description, **This cannot be undone.** Press Escape. Expected: focus returns to the **Delete** button and is announced.

A browser test can pin the focus behaviour:

```python
from playwright.sync_api import expect

BASE_URL = "http://127.0.0.1:8000"


def test_modal_returns_focus_to_trigger(page):
    page.goto(BASE_URL + "/users")
    trigger = page.locator("#user-row-1").get_by_role("button", name="Delete")
    trigger.click()
    dialog = page.get_by_role("dialog")
    expect(dialog).to_be_visible()
    expect(dialog).to_contain_text("Delete")
    page.keyboard.press("Escape")
    expect(dialog).to_be_hidden()
    expect(trigger).to_be_focused()


def test_inline_edit_restores_focus(page):
    page.goto(BASE_URL + "/users")
    row = page.locator("#user-row-1")
    row.get_by_role("button", name="Edit").click()
    row.get_by_label("Name").fill("Ada Lovelace")
    row.get_by_role("button", name="Save").click()
    expect(row.get_by_role("button", name="Edit")).to_be_focused()
```

The server must be running and seeded for these tests.

**Common failures and fixes:**

- **No visible focus ring** means CSS sets `outline: none` without a replacement; restore `:focus-visible`.
- **Tab escapes the modal** means `x-trap` is absent or the focus plugin loaded after Alpine; check script order and the Console.
- **Focus falls to the body after a swap** means the focused element was replaced; target a stable ancestor or restore focus in `htmx:afterSwap`.
- **A status message is never announced** means the live region was inserted with the message, uses `display: none`, or already contained the same text; keep it in the layout and change its text.
- **The whole table is announced** means `aria-live` sits on `#users-panel`; move it to the small status region.
- **The skip link scrolls but focus stays at the top** means the target lacks `tabindex="-1"`.
- **A screen reader says only "button"** means the control has no accessible name; add visible text or `aria-label`.
- **The dialog has no name** means `aria-labelledby` points at a missing id.
- **The dropdown does not announce its state** means `:aria-expanded` is not bound to the same value as `x-show`.

Success: the whole application is operable with the keyboard alone, focus is visible and returns to a predictable place, the modal traps and releases focus, and search, pagination and inline editing each produce one short announcement.
</details>

## Phase 10: Security, testing and deployment

**Objective:** Make the application safe, testable and available to users.

### Section 91: Understanding authentication

<details>
<summary>
Explain authentication.
Introduce user accounts, login credentials and identity verification.
Explain the difference between authentication and authorization.
</summary>

---

Authentication is how an application answers one question: **who are you?** An **identity** is a claim — "I am Harper Lee, and my email address is harper@example.com." **Authentication** is the process of checking that claim.

The pieces:

- A **user account** is the stored record of a person: an id, a name, an email address and, once we add it, a hashed password. The account exists whether or not the person is currently signed in.
- **Login credentials** are the evidence a person presents. In our application they will be an email address and a password. Other systems use a passkey, a one-time code or a fingerprint.
- **Identity verification** is the server's job: it finds the account, checks the evidence and either accepts or rejects the claim. The browser cannot be trusted to decide; anything it sends can be forged.

Authentication and **authorization** are different questions. Authentication asks **who are you?** Authorization asks **what are you allowed to do?** A key-card analogy: the card reader authenticates you at the door; the list of rooms your card opens authorizes you inside. In our application, every visitor can authenticate by logging in, but only an administrator will be allowed to delete records.

The distinction matters because the two fail differently. If authentication is weak, one person can act as another. If authorization is missing, a legitimate logged-in user can perform actions reserved for administrators. We will need both, and Section 93 will show how sessions carry a proved identity from one request to the next.
</details>

<details>
<summary>
Design the registration and login workflow for our application.
Identify the information required and the screens involved.
Do not implement password handling yet.
</summary>

---

This is a design, not code. We are deciding what information the application collects and which screens exist before touching passwords.

**Registration** needs four fields and one screen. The fields are a **name**, an **email address**, a **password** and a **confirmation** (the password typed a second time). The screen has a single **Create account** button. The server will check that the name is present, that the email looks like an address, that the password is long enough, that the two passwords match and that the email is not already used. Errors appear beside the form with the values the person typed still in place.

**Login** needs two fields and one screen: **email** and **password**, plus a **Log in** button. There is no confirmation field and no "remember me" yet. A link to registration sits below the form.

The **screens** are:

- `/register` — the registration form.
- `/login` — the login form, with a success message after registration.
- `/dashboard` — the protected destination after a successful login.
- `/logout` — not a screen, but an action that ends the session.

The **account record** will be one row in `users`: `id`, `name`, `email`, `created`. Section 92 adds a hashed password column and Section 93 adds an administrator flag, so the design leaves room for both.

The **flow** is: register → server validates → account stored → redirect to login → log in → server checks credentials → dashboard. Each form submits with POST, and each successful state change ends in a **redirect**, so refreshing a page never repeats the submission. Invalid credentials produce one generic message, never "that email exists" or "wrong password."

No password handling is implemented here. The next section decides how the password is stored.
</details>

<details>
<summary>
Walk through the proposed login process and identify the expected outcomes for valid and invalid credentials.
</summary>

---

Walk through `/login` with a known account and then with bad input.

**Valid credentials.** The browser sends `POST /login` with the email and password. The server finds the account by email, verifies the password and creates a session. The response is **303 See Other** with `Location: /dashboard`. The browser follows it. The dashboard shows the person's name and the navigation shows **Log out**. The session cookie appears in DevTools under Application → Cookies. Refresh the dashboard: it still loads, proving the identity persisted across requests.

**Wrong password.** The server finds the account but the password check fails. The response is **401 Unauthorized** with the login page again, or **200** with an error message; either is acceptable if the status and the page agree. The message must be the generic **"Email or password is incorrect."** No session is created and no cookie is set. The form keeps the email so the person does not retype it, but never the password.

**Unknown email.** Expected behaviour is identical to a wrong password, including the same message and roughly the same response time. Distinguishing the two lets an attacker enumerate which addresses have accounts.

**Missing or malformed input.** An empty email, an empty password or an email without `@` produces a validation message and no credential check. The response should be 400 or 422, or 200 with the form; a 500 is a bug.

**Already signed in.** Visiting `/login` while signed in should redirect to `/dashboard`; otherwise the person can get stuck on a form they do not need.

**Access while signed out.** Visiting `/dashboard` without a session redirects to `/login` with a 303. The private content must never be included in that response.

**Common mistakes:** a redirect loop because `/login` itself requires a session; a cookie that is not set because `Secure` is on while testing over plain HTTP; and passwords placed in a URL or a log line.

Success: valid credentials reach the dashboard, invalid credentials stay on the login page with the same generic message, and no private page renders without a session. Section 93 implements this design with `SessionMiddleware`.
</details>

### Section 92: Secure registration and login

<details>
<summary>
Explain password hashing.
Explain why applications must not store readable passwords.
Introduce a reputable password-hashing library and explain the difference between hashing and encryption.
</summary>

---

Hashing is a one-way transformation. Feed a password in, get a fixed-length string out. There is no way back. **Encryption** is different: it is reversible with the right key, like a locked box. Passwords should be **hashed**, not encrypted, because the application never needs to recover the original; it only needs to check a new attempt against the stored value.

Why storing readable passwords is unacceptable: a database copy, a backup file, a log line or an insider exposes every password at once. People reuse passwords, so a breach here becomes a breach of their email and bank accounts. A server should be able to say "this password matches" without ever being able to say what the password was.

A **salt** is a random value generated for each password and stored with it. Two people with the same password get different hashes, which defeats precomputed tables. Good password hashing is also deliberately slow and tunable, so guessing millions of candidates costs real time.

We will use **argon2-cffi**, the Python binding for Argon2, the winner of the Password Hashing Competition. Install it once:

```bash
python -m pip install argon2-cffi
```

It provides `PasswordHasher`:

```python
from argon2 import PasswordHasher

ph = PasswordHasher()
stored = ph.hash("correct horse battery staple")
ph.verify(stored, "correct horse battery staple")  # True
```

The stored string begins with `$argon2id$` and carries the parameters, salt and hash. `verify` raises `VerifyMismatchError` for a wrong password and `InvalidHashError` for a damaged stored value; our wrapper catches their common base, `VerificationError`, and returns `False`. Never write your own hashing scheme, and never use a fast general-purpose hash such as SHA-256 for passwords; they are designed to be fast, which is exactly what an attacker wants.
</details>

<details>
<summary>
Implement registration and login.
Store user accounts in SQLite and store only securely hashed passwords.
Use our existing FastAPI and htpy architecture.
</summary>

---

We add one column to the existing table, one dependency, a small data-access layer, two page functions and one router. The password is hashed before it reaches SQLite and is never logged.

**1. The schema.** Add the password column:

```bash
sqlite3 database/app.db \
  "ALTER TABLE users ADD COLUMN password_hash TEXT;"
```

The column is nullable because old rows exist; new registrations always fill it. Old rows with a null hash simply cannot log in.

**2. Configuration.** In `app/config.py`, keep the database path in one place:

```python
import os
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
DATABASE_PATH = os.environ.get(
    "DATABASE_PATH",
    str(BASE_DIR / "database" / "app.db"),
)
```

**3. Data access.** In `app/database.py`, add the hashing helpers and account functions:

```python
import sqlite3

from argon2 import PasswordHasher
from argon2.exceptions import VerificationError

from app.config import DATABASE_PATH

ph = PasswordHasher()


def get_connection():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def hash_password(password: str) -> str:
    return ph.hash(password)


def verify_password(stored_hash: str, password: str) -> bool:
    if not stored_hash:
        return False
    try:
        return ph.verify(stored_hash, password)
    except VerificationError:
        return False


def create_user(name: str, email: str, password: str) -> int:
    connection = get_connection()
    try:
        cursor = connection.execute(
            """
            INSERT INTO users (name, email, password_hash, created)
            VALUES (?, ?, ?, CURRENT_TIMESTAMP)
            """,
            (name, email, hash_password(password)),
        )
        connection.commit()
        return cursor.lastrowid
    finally:
        connection.close()


def get_user_by_email(email: str):
    connection = get_connection()
    try:
        return connection.execute(
            """
            SELECT id, name, email, password_hash, created
            FROM users
            WHERE email = ?
            """,
            (email,),
        ).fetchone()
    finally:
        connection.close()
```

`sqlite3.Row` lets code read `user["email"]` by name. The `?` placeholders keep values out of the SQL text. `hash_password` runs Argon2 before the insert, so the database never receives the plain password.

**4. Validation and routes.** In `app/routes/auth.py`:

```python
import sqlite3

from fastapi import APIRouter, Form
from fastapi.responses import HTMLResponse, RedirectResponse

from app import database
from app.pages import login_page, register_page, welcome_page

router = APIRouter()


def is_valid_email(email: str) -> bool:
    local, _, domain = email.partition("@")
    return (
        bool(local)
        and "." in domain
        and not domain.startswith(".")
        and not domain.endswith(".")
    )


def validate_registration(name, email, password, confirm):
    if not name or len(name) > 60:
        return "Enter a name between 1 and 60 characters."
    if not is_valid_email(email):
        return "Enter a valid email address."
    if len(password) < 12:
        return "Use at least 12 characters for your password."
    if password != confirm:
        return "The two passwords do not match."
    return None


@router.get("/register", response_class=HTMLResponse)
def show_register():
    return HTMLResponse(str(register_page()))


@router.post("/register", response_class=HTMLResponse)
def register(
    name: str = Form(...),
    email: str = Form(...),
    password: str = Form(...),
    confirm: str = Form(...),
):
    name = name.strip()
    email = email.strip().lower()
    error = validate_registration(name, email, password, confirm)
    if error:
        return HTMLResponse(
            str(register_page(name=name, email=email, error=error)),
            status_code=400,
        )
    try:
        database.create_user(name, email, password)
    except sqlite3.IntegrityError:
        return HTMLResponse(
            str(register_page(
                name=name,
                email=email,
                error="That email address is already registered.",
            )),
            status_code=400,
        )
    return RedirectResponse("/login?registered=1", status_code=303)


@router.get("/login", response_class=HTMLResponse)
def show_login(registered: int = 0):
    message = "Account created. Please log in." if registered else None
    return HTMLResponse(str(login_page(message=message)))


@router.post("/login", response_class=HTMLResponse)
def login(email: str = Form(...), password: str = Form(...)):
    email = email.strip().lower()
    user = database.get_user_by_email(email)
    if user is None or not database.verify_password(
        user["password_hash"], password
    ):
        return HTMLResponse(
            str(login_page(email=email, error="Email or password is incorrect.")),
            status_code=401,
        )
    return HTMLResponse(str(welcome_page(user["name"])))
```

The login response proves the credentials but does not yet keep the person signed in; Section 93 adds the session cookie. The error message never says whether the email or the password was wrong, because that would reveal which accounts exist.

The email check is deliberately simple: it catches obvious typos, not every invalid address. Only a confirmation message sent to the address can prove that it exists and belongs to the person.

**5. The pages.** In `app/pages.py`, using the existing `layout`, add forms with labels and a hidden-free design (CSRF arrives in Section 94):

```python
def register_page(name="", email="", error=None):
    error_block = p(class_="error")[error] if error else ""
    return layout("Create an account", [
        h1["Create an account"],
        error_block,
        form(method="post", action="/register")[
            div(class_="field")[
                label(for_="name")["Name"],
                input(type="text", id="name", name="name",
                      value=name, required=True),
            ],
            div(class_="field")[
                label(for_="email")["Email"],
                input(type="email", id="email", name="email",
                      value=email, required=True),
            ],
            div(class_="field")[
                label(for_="password")["Password"],
                input(type="password", id="password", name="password",
                      minlength=12, required=True),
            ],
            div(class_="field")[
                label(for_="confirm")["Confirm password"],
                input(type="password", id="confirm", name="confirm",
                      minlength=12, required=True),
            ],
            button(type="submit", class_="button primary")["Create account"],
        ],
        p[a(href="/login")["Already have an account?"]],
    ])


def login_page(email="", error=None, message=None):
    notice = p(class_="message")[message] if message else ""
    error_block = p(class_="error")[error] if error else ""
    return layout("Log in", [
        h1["Log in"],
        notice,
        error_block,
        form(method="post", action="/login")[
            div(class_="field")[
                label(for_="email")["Email"],
                input(type="email", id="email", name="email",
                      value=email, required=True),
            ],
            div(class_="field")[
                label(for_="password")["Password"],
                input(type="password", id="password", name="password",
                      required=True),
            ],
            button(type="submit", class_="button primary")["Log in"],
        ],
        p[a(href="/register")["Create an account"]],
    ])


def welcome_page(name):
    return layout("Signed in", [
        h1["Credentials accepted"],
        p[f"Welcome, {name}. Registration and password checking work."],
        p["Session handling arrives in the next section."],
    ])
```

Each `input` has `name`, `id` and a matching `label`: the name is what FastAPI receives, and the id is what the label points at.

**6. Wire the router.** In `app/main.py`:

```python
from app.routes.auth import router as auth_router

app.include_router(auth_router)
```

Remove the old `/register` and `/login` functions from `app/main.py` if they exist, or two routes will claim the same path. Run `uvicorn app.main:app --reload` and visit `/register`.
</details>

<details>
<summary>
Test registration, successful login, incorrect passwords and duplicate email addresses.
Verify that passwords are never stored in readable form.
</summary>

---

Work through these checks in order. Each has a precise expected result.

**1. Schema.** Run the migration and confirm the column:

```bash
sqlite3 database/app.db "PRAGMA table_info(users);"
```

Expected: a row named `password_hash`. Without it, registration fails with `no such column: password_hash`.

**2. Valid registration.** Start `uvicorn app.main:app --reload`, open `/register`, enter `Harper`, `harper@example.com` and `correct-horse-battery` twice, then submit. Expected: a redirect to `/login?registered=1` with **Account created. Please log in.** Check the row:

```bash
sqlite3 database/app.db \
  "SELECT name, email, password_hash FROM users WHERE email='harper@example.com';"
```

Expected: the name and email, and a `password_hash` beginning `$argon2id$`. It must not equal the password.

**3. Duplicate email.** Register the same address again. Expected: status 400, **That email address is already registered.**, and still one matching row. If the page shows 500 with `UNIQUE constraint failed`, the `IntegrityError` is not caught.

**4. Successful login.** Open `/login` and enter the same credentials. Expected: 200 and a page saying the credentials were accepted. No session exists yet, so refreshing does not keep you signed in; that arrives in Section 93.

**5. Wrong password.** Submit the right email with `wrong-password`. Expected: status 401 and the generic **Email or password is incorrect.**, with no mention of which field failed.

**6. Unknown email.** Expected: the same message and status as step 5.

**7. Validation.** Try a name of spaces only, `not-an-email`, an 11-character password, and two passwords that differ. Expected: each is rejected with its own message and no row is created.

**8. No readable password.** Search the database file for the password text:

```bash
grep -a "correct-horse-battery" database/app.db
echo $?
```

Expected: no matching line and exit status 1. Argon2 stored a salt and a hash, not the password.

**Common errors.** **422 Unprocessable Entity** means the form field names do not match the route parameters (`password` versus `confirm`). **500 on login** often means an argon2 verification error was not caught, or a legacy row holds a malformed hash. **500 on registration** means `sqlite3.IntegrityError` escaped. **A hash equal to the password** means the raw value was inserted.

Success: every outcome behaves as described, and no command finds the password in the database.
</details>

### Section 93: Sessions and permissions

<details>
<summary>
Explain how sessions allow applications to remember logged-in users.
Introduce session cookies and basic permissions.
Explain how authentication differs from authorization.
</summary>

---

HTTP is **stateless**: each request arrives as a stranger. The server does not automatically know that the request for `/dashboard` came from the person who logged in a moment ago. A **session** is the application's way of remembering.

The sequence:

1. After a successful login, the server creates a session and records who the person is.
2. It sends that session to the browser in a **session cookie**.
3. On every later request, the browser sends the cookie back.
4. The server verifies the cookie and learns who the person is.

A useful analogy is a cloakroom ticket. You hand over your coat once and receive a numbered ticket. Later you show the ticket; you do not have to prove your identity again. The ticket is evidence of the earlier check, not the coat itself.

A **cookie** is a small piece of text the server asks the browser to store and return for a particular site. Cookies have security settings:

- **HttpOnly** stops JavaScript from reading the cookie, which limits the damage from cross-site scripting.
- **Secure** sends the cookie only over HTTPS.
- **SameSite=Lax** stops other sites from sending it on most cross-site requests, which reduces cross-site request forgery.
- **Max-Age** makes the cookie expire, so a stolen cookie is not useful forever.

Our session cookie is **signed**. Starlette's `SessionMiddleware` stores the session data in the cookie and signs it with a secret key. The browser can read it but cannot change it without invalidating the signature. The secret key must therefore be long, random and kept out of source control.

**Authentication** proves who someone is; **authorization** decides what they may do. A session answers the first. Every protected request still has to ask the second: is this person an ordinary user or an administrator, and is this action allowed?
</details>

<details>
<summary>
Implement secure session handling.
Protect private application pages and create a basic distinction between ordinary users and administrators.
</summary>

---

Sessions need a secret key and one middleware. Permissions need one extra column and two small dependencies.

**1. The administrator flag.** Add the column:

```bash
sqlite3 database/app.db \
  "ALTER TABLE users ADD COLUMN is_admin INTEGER NOT NULL DEFAULT 0;"
```

Existing rows become ordinary users. Promote one account by hand:

```bash
sqlite3 database/app.db \
  "UPDATE users SET is_admin = 1 WHERE email = 'admin@example.com';"
```

**2. The secret key.** In `app/config.py`, add:

```python
SECRET_KEY = os.environ.get("SECRET_KEY", "dev-only-change-me")
COOKIE_SECURE = os.environ.get("COOKIE_SECURE", "0") == "1"
```

Generate a real key for anything beyond local practice:

```bash
python -c "import secrets; print(secrets.token_hex(32))"
export SECRET_KEY="the value printed above"
```

Set it in the shell, not in a committed file. If the key changes, every existing session becomes invalid, which is the correct response to a suspected leak.

**3. The middleware.** In `app/main.py`, before the routers:

```python
from starlette.middleware.sessions import SessionMiddleware

from app.config import COOKIE_SECURE, SECRET_KEY

app.add_middleware(
    SessionMiddleware,
    secret_key=SECRET_KEY,
    session_cookie="webonomicon_session",
    max_age=60 * 60 * 8,
    same_site="lax",
    https_only=COOKIE_SECURE,
)
```

The middleware parses the signed cookie on every request and exposes a dictionary as `request.session`. `https_only` must stay false only while testing over plain HTTP; with it true over HTTP the browser never sends the cookie and login appears broken. Section 100 makes the production value explicit.

**4. Login and logout.** In `app/routes/auth.py`, add `request: Request` to the login function's parameters (and import `Request`). Then replace the old `return HTMLResponse(str(welcome_page(...)))` line with these three lines, after the successful password check:

```python
request.session.clear()
request.session["user_id"] = user["id"]
return RedirectResponse("/dashboard", status_code=303)
```

`clear()` throws away anything from a previous session before the new identity is stored. Logout is a POST:

```python
@router.post("/logout")
def logout(request: Request):
    request.session.clear()
    return RedirectResponse("/", status_code=303)
```

**5. Permission dependencies.** In the same module:

```python
from fastapi import Depends, HTTPException, Request

class NotSignedIn(Exception):
    pass


def current_user(request: Request):
    user_id = request.session.get("user_id")
    if user_id is None:
        return None
    return database.get_user_by_id(user_id)


def require_user(request: Request):
    user = current_user(request)
    if user is None:
        raise NotSignedIn()
    return user


def require_admin(user=Depends(require_user)):
    if not user["is_admin"]:
        raise HTTPException(status_code=403, detail="Administrators only")
    return user
```

Add `get_user_by_id` to `app/database.py`, selecting `id, name, email, is_admin, created` with a `?` placeholder. The role is read from the database on every request, so demoting an administrator takes effect immediately; do not trust a role copied into the session.

**6. Protect the routes.** `app/routes/dashboard.py`:

```python
@router.get("/dashboard", response_class=HTMLResponse)
def dashboard(user=Depends(require_user)):
    return HTMLResponse(str(dashboard_page(user)))
```

`app/routes/users.py` uses `Depends(require_user)` for listing and `Depends(require_admin)` for deletion:

```python
@router.get("/users", response_class=HTMLResponse)
def list_users(user=Depends(require_user)):
    return HTMLResponse(str(users_page(database.list_users(), user)))


@router.post("/users/{user_id}/delete")
def delete_user(user_id: int, admin=Depends(require_admin)):
    database.delete_user(user_id)
    return RedirectResponse("/users", status_code=303)


@router.get("/admin/users", response_class=HTMLResponse)
def admin_users(admin=Depends(require_admin)):
    return HTMLResponse(str(users_page(database.list_users(), admin)))
```

In `app/main.py`, register a handler that turns `NotSignedIn` into a redirect:

```python
from fastapi.responses import RedirectResponse
from app.routes.auth import NotSignedIn

@app.exception_handler(NotSignedIn)
async def redirect_to_login(request, exc):
    return RedirectResponse("/login", status_code=303)
```

Include the routers and remove duplicate inline routes:

```python
from app.routes import auth, dashboard, users

app.include_router(auth.router)
app.include_router(dashboard.router)
app.include_router(users.router)
```

The handler is a convenience for browsers. The real rule lives in `require_user` and `require_admin`, so a crafted request that skips the navigation still gets a 303 or 403. Hiding a button is presentation; the dependency is enforcement.
</details>

<details>
<summary>
Test access while logged out, logged in as an ordinary user and logged in as an administrator.
Verify that permissions are enforced by the backend.
</summary>

---

Create two accounts: an ordinary user and an administrator. Promote the second with the `UPDATE` from the previous answer, then log in as each in turn.

**1. Signed out.**

- Open `/dashboard` in a private window. Expected: 303 to `/login`; no dashboard content in the response.
- Open `/users`. Expected: the same redirect.
- Submit `POST /users/1/delete` without a session, for example from the browser console with `fetch('/users/1/delete', {method: 'POST'})`. Expected: a redirect or 401/403, and the user still exists.

**2. Signed in as an ordinary user.**

- Log in. Expected: 303 to `/dashboard`, then a page showing the person's name.
- Open DevTools → Application → Cookies. Expected: `webonomicon_session` with `HttpOnly` and `SameSite=Lax`. `Secure` is absent locally because the site is HTTP; it must be present in production.
- Open `/dashboard` directly. Expected: 200.
- Open `/users`. Expected: 200.
- Open `/admin/users`. Expected: 403. If it renders, `require_admin` is missing from that route.
- Try the delete action from the console even though the button is hidden. Expected: 403 and the record remains. Check with `SELECT COUNT(*)`.
- Inspect the page source. Expected: no admin controls; but do not treat their absence as the security control.

**3. Signed in as an administrator.**

- Log out and log in as the promoted account. Expected: the dashboard shows the management link.
- Open `/admin/users`. Expected: 200.
- Open `/users` and delete a throwaway record. Expected: 303 back to the list and one fewer row.
- Demote the account while still signed in:

```bash
sqlite3 database/app.db \
  "UPDATE users SET is_admin = 0 WHERE email = 'admin@example.com';"
```

- Reload and try to delete again. Expected: 403 on the next request. If it still works, the route is trusting a role cached in the session instead of reading the database.

**4. Tampering and logout.**

- Edit the session cookie value in DevTools and reload `/dashboard`. Expected: the signature fails and the request is treated as signed out.
- Click **Log out**. Expected: 303 home, the cookie is cleared, and `/dashboard` redirects to login.

**Common errors:** a redirect loop because `/login` requires a session; a cookie missing `Secure` in production; a 500 because `request.session` is used without `SessionMiddleware`; permissions checked only in the template. Success: every protected action is refused by the server when the role does not allow it, regardless of the interface.
</details>

### Section 94: Web application security

<details>
<summary>
Explain common web application security risks.
Introduce SQL injection, cross-site scripting, cross-site request forgery, weak passwords and insecure cookies.
Use plain-English examples.
</summary>

---

Five risks account for most beginner web-application failures.

**SQL injection.** A program builds a database command by gluing user text into the command. If the email field receives `' OR '1'='1`, the command becomes a question that is always true, and the attacker logs in without a password. A value such as `'; DROP TABLE users; --` can destroy data. The defence is **parameterized SQL**: the SQL text and the values travel separately, so a value is always treated as data. Never build a query with `f`-strings. PyPika can build the structure, but values still go through `?` placeholders.

**Cross-site scripting (XSS).** A person enters `<script>alert(document.cookie)</script>` as their name. If the application inserts that text into a page as raw HTML, every visitor runs the script, and it can read page content or act as that user. The defence is **escaping**: htpy escapes ordinary strings automatically, converting `<` to `&lt;`. Do not mark user input as raw HTML, and use Alpine's `x-text` rather than `x-html`.

**Cross-site request forgery (CSRF).** You are logged in to our application. You visit an attacker's page, which silently submits a form to our site. The browser attaches your session cookie automatically, so the request looks legitimate and deletes a record. The defences are **SameSite** cookies and a **CSRF token**: a random value stored in your session and echoed in each form, which the attacker's page cannot read.

**Weak passwords.** Short or common passwords fall to guessing and to **credential stuffing**, where passwords leaked from another site are tried here. People reuse passwords, so a breach elsewhere becomes a breach here. Require length, encourage passphrases, and hash with Argon2 so each guess is slow.

**Insecure cookies.** A session cookie without **HttpOnly** can be read by an XSS script. Without **Secure** it can travel over plain HTTP. Without **SameSite** it is attached to cross-site requests. A very long lifetime extends the damage if it is stolen. Set all three and a sensible expiry.

The common thread: never trust input, never trust the browser to enforce a rule, and keep secrets and credentials out of places users can read.
</details>

<details>
<summary>
Review our application and implement appropriate protections.
Check parameterized SQL, safe HTML generation, CSRF protection, session settings and password handling.
Explain every security change.
</summary>

---

Review the five areas in order. Each change is small and has a reason.

**1. Parameterized SQL.** Search for string-built queries:

```bash
grep -rn "f\"SELECT\|f'SELECT\|f\"INSERT\|f'INSERT\|\.format(" app
```

Expected: no matches. Every `execute` call passes values as the second argument:

```python
connection.execute(
    "SELECT id, name, email FROM users WHERE email = ?",
    (email,),
)
```

The `?` keeps the value out of the SQL grammar. PyPika may build the `SELECT` and `WHERE` structure, but user values still travel separately; query construction is not the same thing as parameter binding. Never interpolate a name, email, search term or id into SQL text, even when it "looks safe."

**2. Safe HTML.** htpy escapes strings by default:

```python
p[f"Signed in as {user['name']}."]
```

If the name is `<script>alert(1)</script>`, the page shows that text and does not run it. The danger is bypassing escaping with `Markup`, raw HTML strings or Alpine's `x-html`. Search for those:

```bash
grep -rn "Markup\|x-html" app
```

Expected: none for user-controlled values. Use `x-text` when Alpine should display input. Escape output at the point of rendering; do not try to strip dangerous characters on input.

**3. CSRF protection.** Add `app/security.py`:

```python
import hmac
import secrets

from fastapi import HTTPException, Request


def get_csrf_token(request: Request) -> str:
    token = request.session.get("csrf_token")
    if token is None:
        token = secrets.token_urlsafe(32)
        request.session["csrf_token"] = token
    return token


def check_csrf(request: Request, submitted: str) -> None:
    expected = request.session.get("csrf_token")
    if not expected or not submitted:
        raise HTTPException(status_code=403, detail="Missing CSRF token")
    if not hmac.compare_digest(
        expected.encode("utf-8"), submitted.encode("utf-8")
    ):
        raise HTTPException(status_code=403, detail="Invalid CSRF token")
```

The token is random and lives in the session, which `SessionMiddleware` signs; an attacker cannot read it from another site or alter it without breaking the signature. `compare_digest` compares without leaking timing.

Every state-changing form carries it in a hidden field:

```python
def register_page(csrf_token="", name="", email="", error=None):
    error_block = p(class_="error")[error] if error else ""
    return layout("Create an account", [
        h1["Create an account"],
        error_block,
        form(method="post", action="/register")[
            input(type="hidden", name="csrf_token", value=csrf_token),
            # ... the visible fields from Section 92 ...
            button(type="submit")["Create account"],
        ],
    ])
```

In `app/routes/auth.py`, import the helpers with `from app.security import check_csrf, get_csrf_token`. The route creates the token on GET and checks it on POST:

```python
@router.get("/register", response_class=HTMLResponse)
def show_register(request: Request):
    return HTMLResponse(str(register_page(
        csrf_token=get_csrf_token(request),
    )))


@router.post("/register", response_class=HTMLResponse)
def register(
    request: Request,
    csrf: str = Form(""),
    name: str = Form(...),
    email: str = Form(...),
    password: str = Form(...),
    confirm: str = Form(...),
):
    check_csrf(request, csrf)
    # ... validation, hashing and insert as before ...
```

`csrf` uses an empty default rather than `Form(...)`, so a missing field reaches `check_csrf` and receives a deliberate 403 instead of FastAPI's generic 422. Every render of a form, including the error response after a failed validation, must pass the current token; call `get_csrf_token(request)` there too. Repeat the hidden field and `check_csrf` call for login, logout, create, edit and delete. A GET must never change data, so protection on POST covers every mutation. `SameSite=Lax` remains as a second layer, not the only one.

**4. Session settings.** Keep `same_site="lax"`, `max_age` of a working day, and `https_only` tied to configuration. `SessionMiddleware` sets `HttpOnly` on its cookie. Do not store passwords, password hashes or other secrets in the session: the payload is signed, not encrypted, and the browser can read it. Store the user id only.

**5. Password handling.** Argon2id, a minimum length of 12, one generic login error, and no password in logs, URLs or error pages. A failed login returns 401 without revealing whether the email exists. Never add the password to a log line while debugging.

**6. Errors.** Unexpected exceptions should produce a generic 500 page and a full traceback in the server log, never in the browser. Add a handler in `app/main.py` later, when we prepare production settings in Section 100.

Explain the diff in the commit message: parameterized values, escaped output, token checked before mutation, cookie flags, hashed passwords. If any one of these is missing, the application is not ready to face the internet.
</details>

<details>
<summary>
Create a security testing checklist.
Verify that user input is handled safely, unauthorized users cannot access private pages and state-changing requests have CSRF protection.
</summary>

---

Use this checklist against a running copy with at least one ordinary account and one administrator. Record the actual result beside each item; do not tick an item because the code "looks right."

**Input handling**

- [ ] Register with the name `<script>alert(1)</script>`. Expected: the name is stored and displayed as text, the page source contains `&lt;script&gt;`, and no dialog appears. A dialog means raw HTML is reaching the browser.
- [ ] Enter `' OR '1'='1` as the login email. Expected: the normal "Email or password is incorrect." message, no session, no SQL error.
- [ ] Enter `x'; DROP TABLE users; --` as a search or name value. Expected: no table is dropped; `SELECT COUNT(*) FROM users;` still works.
- [ ] Enter angle brackets and quotes in every text field. Expected: they round-trip unchanged and never alter the page structure.

**Authentication and authorization**

- [ ] Signed out, request `/dashboard` and `/users`. Expected: 303 to `/login`, with no private content in the response.
- [ ] Signed in as an ordinary user, navigate directly to an admin-only URL and attempt a delete from the browser console. Expected: 403 and the record remains.
- [ ] Signed in as an administrator, perform the same delete. Expected: success.
- [ ] Demote the administrator in the database and retry without logging out. Expected: 403 on the next request.
- [ ] Edit the session cookie in DevTools. Expected: treated as signed out; no private page renders.

**CSRF**

- [ ] Submit a normal form while signed in. Expected: success.
- [ ] Remove the hidden `csrf_token` field in DevTools and submit. Expected: 403 and no database change.
- [ ] Change the token value to `abc` and submit. Expected: 403.
- [ ] Create a local HTML file on another origin with a form posting to the application, open it while signed in and submit. Expected: 403 or no session attached; the record is unchanged.
- [ ] Confirm every state-changing route is POST and calls `check_csrf`; expected: no mutation reachable by GET.

**Passwords and cookies**

- [ ] Register with an 11-character password. Expected: rejected with the length message.
- [ ] Inspect the users table. Expected: `$argon2id$` hashes, no plaintext.
- [ ] Search the database for the password text. Expected: no match.
- [ ] Inspect the cookie in DevTools. Expected: `HttpOnly`, `SameSite=Lax`, `Secure` in production, and a finite expiry.
- [ ] Submit a wrong password. Expected: 401 with the same generic message as an unknown email.

**Diagnosis.** A 403 on every form means the token is missing from the form or the session cookie is not being sent. A delete that succeeds with a missing token means `check_csrf` is absent from that route. A script dialog means output is not escaped. A `no such table` error means SQL injection succeeded and the table was dropped; restore from backup and fix the query. Success: every item behaves as stated, and the database is unchanged by the rejected attempts.
</details>

### Section 95: Introduction to pytest

<details>
<summary>
Introduce pytest.
Explain what automated testing is and why developers use tests.
Introduce test functions, assertions and test results.
</summary>

---

**Automated testing** means writing code that checks other code. You already test manually: open the page, type a password, look at the result. An automated test does the same check, but in Python, so it can run in under a second and run again after every change.

Tests matter for four reasons:

- **Regressions.** A change that fixes one feature often breaks another. A test that passed yesterday and fails today points at the change.
- **Confidence.** With tests, you can improve code without re-clicking every screen.
- **Documentation.** A test records the expected behaviour in executable form.
- **Design.** Code that is easy to test is usually split into small functions with clear inputs and outputs.

**pytest** is a Python testing tool. It discovers test files whose names begin with `test_` or end with `_test.py`, and test functions whose names begin with `test_`. It needs no base class and no special assertion method: an ordinary `assert` is enough.

A **test function** usually has three parts, sometimes called arrange, act and assert:

```python
def test_rejects_missing_at_sign():
    result = is_valid_email("harper.example.com")   # arrange and act
    assert result is False                          # assert
```

An **assertion** is a statement that must be true. `assert result is False` says "if this is not exactly `False`, the test has failed." When the assertion holds, pytest says nothing and moves on. When it fails, pytest reports the file, the function and the values involved.

A **test result** is one of three things: **passed** (the function returned normally and every assertion held), **failed** (an assertion was false) or **error** (the test itself raised an unexpected exception, often during setup). The summary line counts each kind.

We will start with a **unit test**: one small function, called directly, with no server and no database. Section 96 adds database tests; Section 97 adds HTTP tests; Section 98 adds browser tests. Each level gives different evidence.
</details>

<details>
<summary>
Install pytest and create a simple test for one of our Python functions.
Explain the test and the assertion.
</summary>

---

Install pytest into the project's virtual environment:

```bash
python -m pip install pytest
```

Add `pytest` to `requirements.txt` so another machine can install it. No other package is needed.

Create a folder named `tests` in the project root. Create `tests/test_validation.py`:

```python
from app.routes.auth import is_valid_email


def test_accepts_ordinary_email():
    assert is_valid_email("harper@example.com") is True


def test_rejects_missing_at_sign():
    assert is_valid_email("harper.example.com") is False


def test_rejects_domain_without_dot():
    assert is_valid_email("harper@example") is False


def test_rejects_empty_local_part():
    assert is_valid_email("@example.com") is False
```

The import brings in the same function the registration route uses. Importing the module does not start the server or touch the database, so these tests are fast and isolated.

Each function is one **test case**. Its name starts with `test_`, so pytest finds it automatically. The body follows arrange, act, assert in a single line: call the function with a chosen input, then assert the exact result.

The **assertion** is the check. `assert is_valid_email("harper.example.com") is False` says: "if the function does not return exactly `False`, fail this test." We use `is True` and `is False` rather than a bare `assert is_valid_email(...)` so a function that accidentally returns a non-empty string would still fail. The test names also state the rule, which makes a failure readable.

The four inputs cover four rules: a normal address, a missing `@`, a domain with no dot, and an empty local part. They do not prove the validator handles every possible address; they pin the behaviour we deliberately implemented. Later, when a bug is found, add a test for that exact input before fixing it, so the bug cannot return.

Run the file from the project root with the virtual environment active:

```bash
pytest tests/test_validation.py -q
```

Expected: four dots and `4 passed`. If the import fails with `ModuleNotFoundError: No module named 'app'`, you are not in the project root or the virtual environment is not active.
</details>

<details>
<summary>
Run pytest and explain how to interpret passed and failed tests.
</summary>

---

From the project root, with the virtual environment active:

```bash
pytest -q
```

On a healthy run the output looks like this:

```text
....                                                                     [100%]
4 passed in 0.12s
```

Read it in two parts. The dots are one result per test: `.` means **passed**. The `[100%]` says pytest reached the end of the collected tests. The summary says how many passed, how many failed and how long the run took. A passing test prints nothing else on purpose: silence is success.

A failure looks like this:

```text
.F..                                                                     [100%]
================================== FAILURES ==================================
____________________ test_rejects_missing_at_sign ____________________________

    def test_rejects_missing_at_sign():
>       assert is_valid_email("harper.example.com") is False
E       AssertionError: assert True is False
E        +  where True = is_valid_email('harper.example.com')

tests/test_validation.py:7: AssertionError
1 failed, 3 passed in 0.11s
```

Read from the bottom up. The last line gives the count. The `E` lines name the assertion and show both values. Above them, the arrow points at the exact line in the test. The header names the file and function. In this example the function returned `True` when the test expected `False`: either the validator has a bug, or the test's expectation is wrong. Decide which before changing either.

Useful options:

- `pytest -v` prints one line per test with its full name.
- `pytest -x` stops at the first failure, useful while fixing one problem.
- `pytest tests/test_validation.py::test_rejects_missing_at_sign -v` runs one test.
- `pytest -k email` runs tests whose names contain `email`.

Exit codes: `0` means all selected tests passed, `1` means at least one failed, `2` means the run was interrupted, and `5` means no tests were collected.

**Common errors:**

- **`no tests ran` (exit 5)**: the file is not named `test_*.py`, the function is not named `test_*`, or you are in the wrong folder.
- **`ModuleNotFoundError`**: run from the project root with the virtual environment active.
- **`ImportError` or `SyntaxError`**: the module under test cannot be imported; fix that before blaming the test.
- **A test passes when it should fail**: the assertion may be missing or may compare something always true. Check that it uses the actual return value.
- **A failure caused by changed expectations**: update the test only when the new behaviour is deliberate, and say why in the commit message.

Success: `4 passed`, exit status 0, and you can explain what each dot represents.
</details>

### Section 96: Testing the application

<details>
<summary>
Explain the difference between unit tests and integration tests.
Explain which parts of our application each type should check.
Explain why tests should be able to run repeatedly against a known temporary database.
Do not introduce HTTP clients or browser automation yet.
</summary>

---

A **unit test** checks one small piece in isolation: a validation function, a password helper, a query builder. It calls the function directly, supplies its inputs and asserts its output. No server, no real database and no browser are involved, so a failure points at one function and the test runs in milliseconds.

An **integration test** checks that several pieces work together. In our application the next useful level is the **database layer**: create a user through `app/database.py`, then read the row back through the same module. That exercises the function, the SQL, the schema, the constraints and SQLite together. It is still not an HTTP test: no route, form or response is involved, so a failure points at the data layer rather than at form field names.

What each level should check:

- **Unit tests:** `is_valid_email`, `validate_registration`, password hashing and verification, and any pure function that turns inputs into outputs.
- **Integration tests:** creating, reading, updating and deleting users; the unique email constraint; the default `created` timestamp; hashing on insert and verification on read.
- **Not yet:** routes, status codes, form encoding and redirects belong to HTTP tests in Section 97; HTMX, Alpine.js and layout belong to browser tests in Section 98.

Tests should use a **temporary database** for three reasons. First, they must never modify `database/app.db`, which holds real work. Second, each test needs a **known state**: a test that starts with whatever an earlier test left behind can pass or fail for reasons unrelated to the code. Third, repeatability: the suite must produce the same result on every run, in any order, on any machine. A fresh temporary file per test delivers all three.

The rule that follows is simple: every test creates the data it needs. It does not depend on a row inserted by another test, and it does not assume the table is empty because a previous test cleaned up. The temporary database is created for the test and discarded when it finishes.
</details>

<details>
<summary>
Create tests for database operations, input validation functions, password hashing and verification functions and record creation, editing and deletion at the database level.
Use a separate temporary SQLite database for tests.
Make each test create the data it needs and start from a known state.
</summary>

---

The suite has three parts: a fixture that builds a temporary database, a few data-access functions the tests will exercise, and thirteen new tests. The four `is_valid_email` tests from Section 95 still run alongside them.

**1. The fixture.** Create `tests/conftest.py`:

```python
import sqlite3

import pytest

from app import database

SCHEMA = """
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT NOT NULL,
    is_admin INTEGER NOT NULL DEFAULT 0,
    created TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
"""


@pytest.fixture
def temp_db(tmp_path, monkeypatch):
    path = tmp_path / "test.db"
    connection = sqlite3.connect(path)
    connection.row_factory = sqlite3.Row
    connection.executescript(SCHEMA)
    connection.commit()

    monkeypatch.setattr(database, "DATABASE_PATH", str(path))
    yield connection
    connection.close()
```

`tmp_path` is a built-in pytest fixture that gives each test its own empty folder, so no two tests share a file. `executescript` creates the schema. `monkeypatch.setattr` temporarily replaces the path the application's functions read; pytest restores the original even if the test fails. `yield` marks the setup/test/teardown boundary. The fixture also returns the connection so tests can inspect what the application functions wrote. This assumes `app/database.py` names the path `DATABASE_PATH`; if your code reads `config.DATABASE_PATH` instead, patch that attribute.

**2. Data-access functions.** In `app/database.py`, add the functions the tests will call:

```python
def get_user_by_id(user_id: int):
    connection = get_connection()
    try:
        return connection.execute(
            "SELECT id, name, email, is_admin, created FROM users WHERE id = ?",
            (user_id,),
        ).fetchone()
    finally:
        connection.close()


def list_users():
    connection = get_connection()
    try:
        return connection.execute(
            "SELECT id, name, email, is_admin, created FROM users ORDER BY id"
        ).fetchall()
    finally:
        connection.close()


def update_user(user_id: int, name: str, email: str) -> None:
    connection = get_connection()
    try:
        connection.execute(
            "UPDATE users SET name = ?, email = ? WHERE id = ?",
            (name, email, user_id),
        )
        connection.commit()
    finally:
        connection.close()


def delete_user(user_id: int) -> None:
    connection = get_connection()
    try:
        connection.execute("DELETE FROM users WHERE id = ?", (user_id,))
        connection.commit()
    finally:
        connection.close()
```

`create_user`, `hash_password`, `verify_password`, `is_valid_email` and `validate_registration` already exist from Sections 92 and 95.

**3. The tests.** Create `tests/test_database.py`:

```python
import sqlite3

import pytest

from app import database
from app.routes.auth import validate_registration


def test_accepts_valid_registration():
    message = validate_registration(
        "Harper", "harper@example.com",
        "correct-horse-battery", "correct-horse-battery",
    )
    assert message is None


def test_rejects_short_password():
    message = validate_registration(
        "Harper", "harper@example.com", "too-short", "too-short"
    )
    assert message == "Use at least 12 characters for your password."


def test_rejects_mismatched_passwords():
    message = validate_registration(
        "Harper", "harper@example.com",
        "correct-horse-battery", "different-horse-battery",
    )
    assert message == "The two passwords do not match."


def test_hash_is_not_plaintext_and_uses_argon2id():
    stored = database.hash_password("correct-horse-battery")
    assert stored != "correct-horse-battery"
    assert stored.startswith("$argon2id$")


def test_verify_accepts_correct_password():
    stored = database.hash_password("correct-horse-battery")
    assert database.verify_password(stored, "correct-horse-battery") is True


def test_verify_rejects_wrong_password():
    stored = database.hash_password("correct-horse-battery")
    assert database.verify_password(stored, "wrong-horse-battery") is False


def test_same_password_gets_different_hashes():
    assert database.hash_password("same-password") != database.hash_password(
        "same-password"
    )


def test_create_user_stores_hashed_password(temp_db):
    user_id = database.create_user(
        "Harper", "harper@example.com", "correct-horse-battery"
    )
    row = temp_db.execute(
        "SELECT * FROM users WHERE id = ?", (user_id,)
    ).fetchone()
    assert row["name"] == "Harper"
    assert row["email"] == "harper@example.com"
    assert row["password_hash"] != "correct-horse-battery"
    assert row["password_hash"].startswith("$argon2id$")
    assert row["created"]


def test_duplicate_email_raises(temp_db):
    database.create_user("Harper", "harper@example.com", "correct-horse-battery")
    with pytest.raises(sqlite3.IntegrityError):
        database.create_user(
            "Harper Two", "harper@example.com", "another-long-password"
        )


def test_list_users_returns_created_rows_in_order(temp_db):
    first = database.create_user(
        "Harper", "harper@example.com", "correct-horse-battery"
    )
    second = database.create_user(
        "Sam", "sam@example.com", "another-long-password"
    )
    rows = database.list_users()
    assert [row["id"] for row in rows] == [first, second]


def test_update_user_changes_name_and_email(temp_db):
    user_id = database.create_user(
        "Harper", "harper@example.com", "correct-horse-battery"
    )
    database.update_user(user_id, "Harper Lee", "harper.lee@example.com")
    row = database.get_user_by_id(user_id)
    assert row["name"] == "Harper Lee"
    assert row["email"] == "harper.lee@example.com"


def test_delete_user_removes_row(temp_db):
    user_id = database.create_user(
        "Harper", "harper@example.com", "correct-horse-battery"
    )
    database.delete_user(user_id)
    assert database.get_user_by_id(user_id) is None


def test_each_test_starts_with_an_empty_table(temp_db):
    count = temp_db.execute("SELECT COUNT(*) FROM users").fetchone()[0]
    assert count == 0
```

Every test that touches the database takes `temp_db`; every one that uses it creates its own rows. The final test proves isolation: it expects zero rows even though earlier tests inserted many, because each test received a different file.

The password tests are deliberately slow. Argon2 is designed to resist guessing, so hashing takes real time; a test suite that hashes a dozen times may take a second or two. Do not lower the cost parameters for tests, because that would test a different configuration from production.

Run the new file from the project root:

```bash
pytest tests/test_database.py -q
```

Expected: `13 passed`. Then run the whole suite:

```bash
pytest -q
```

Expected: `17 passed`: these thirteen tests plus the four validation tests from Section 95.
</details>

<details>
<summary>
Run the complete test suite.
Explain every failure and help me fix it before continuing.
</summary>

---

Run:

```bash
pytest -q
```

Expected on a correct implementation:

```text
.................                                                        [100%]
17 passed in 1.60s
```

The exact time varies; the count and the result do not. If the suite passes, verify that it did not touch real data:

```bash
sqlite3 database/app.db "SELECT COUNT(*) FROM users;"
```

Expected: the same count as before the run. If it changed, the fixture is pointing at the real database and some tests are writing there.

When something fails, read the last block from the bottom up: the assertion, the two values, the file and line, then the test name. Use `pytest -x -vv` to stop at the first failure with full names. Diagnose by category:

- **`ModuleNotFoundError: No module named 'app'`**: run from the project root with the virtual environment active. The import in `conftest.py` is the first thing pytest executes.
- **`fixture 'temp_db' not found`**: `conftest.py` is not in `tests/`, or its name is wrong. pytest discovers fixtures in `conftest.py` files, not in ordinary modules.
- **`sqlite3.OperationalError: no such table: users`**: `executescript(SCHEMA)` did not run, or the schema string is malformed. Check the fixture and print `temp_db.execute("SELECT name FROM sqlite_master").fetchall()`.
- **`no such column: password_hash` or `is_admin`**: the test schema is out of date with `app/database.py`. Add the missing column to `SCHEMA`; keep it identical to the production migration.
- **`sqlite3.OperationalError: database is locked`**: two connections are writing at once, or a previous test did not close. Keep the fixture's connection and let the application functions commit and close their own. Do not share one connection across tests.
- **`AssertionError` on a hash**: the test compared the hash with the plaintext, or expected two hashes of the same password to match. Hashes are salted, so they differ; compare by verifying, not by equality.
- **An argon2 `VerificationError` escaping**: `verify_password` must catch it and return `False`. Wrong-password tests should not raise.
- **`UNIQUE constraint failed` during `test_duplicate_email_raises`**: this is expected inside `pytest.raises`. If the test errors instead of passes, the `with pytest.raises(...)` block is missing or wraps the wrong call.
- **`test_each_test_starts_with_an_empty_table` fails**: the fixture is reusing one file across tests, usually because `tmp_path` was replaced by a fixed filename or the fixture is session-scoped. Remove the scope and use the provided path.
- **A test passes alone but fails in the suite**: it depends on data from another test. Give it its own inserts and its own fixture instance.
- **Tests are very slow**: Argon2 is working as intended. Reduce the number of hashes, not the cost parameters.
- **`created` is `None`**: the insert did not set the column and the schema has no default. Align `create_user` and `SCHEMA`.

Fix the code or the test according to which one is wrong. If the test's expectation was mistaken, change the test and say why; do not weaken an assertion merely to make the suite green. Continue to Section 97 only when the suite is at `17 passed` and the real database is unchanged.
</details>

### Section 97: Testing client-server interactions

<details>
<summary>
Explain what a client-server interaction is in our application: a client sends an HTTP request, FastAPI runs the route, the route uses SQLite, and the server sends a response.
Explain why testing a Python function directly does not prove that the route, form handling, validation, database access and response work together.
Introduce a test client: a Python object that sends HTTP requests to our application and returns the response without using a real browser.
Explain requests, responses, status codes, response bodies and redirects in plain English.
Explain why client-server tests should use a temporary database and a known starting state.
Explain what these tests can catch (route paths, HTTP methods, form field names, validation, status codes and database changes) and what they cannot catch (JavaScript, HTMX updates, Alpine.js behaviour and visual appearance).
Do not introduce browser automation yet.
</summary>

---

The quickest way to see the difference is to follow one request.

A **client-server interaction** begins when the client — a browser or a test client — sends an **HTTP request**: a method such as GET or POST, a path such as `/register`, and sometimes form fields. FastAPI receives the request, finds the route that matches that method and path, runs the Python function for the route, and that function may query SQLite. FastAPI then builds an **HTTP response**: a status code, some headers and usually a **response body**, which is the HTML or other content sent back.

A **redirect** is a response that tells the client to make a second request to a different address. After a successful registration, for example, the server may reply with status **303** and a `Location: /login` header, meaning "the work is done; now go here." The browser follows that instruction automatically, which is why the address bar changes.

A unit test calls a Python function directly. That proves the function's own logic, but it does not prove that the route is registered at the right path, that the form field names match the function's parameters, that the response has the expected status code, or that the database write actually happened. Those are exactly the mistakes beginners make most often. A **test client** is a Python object, supplied by FastAPI and built on the `httpx` library, that sends HTTP requests to our application and returns the response without opening a browser. It exercises the whole server-side path.

Client-server tests should use a **temporary database** for two reasons. First, tests must never damage real data. Second, each test should start from a **known state**, so a failure means the code is wrong rather than "someone left a record behind." The fixture creates the temporary database, points the application at it, and removes it afterwards.

These tests **can catch**: wrong route paths, wrong HTTP methods, mismatched form field names, missing validation, incorrect status codes and missing database changes. They **cannot catch**: JavaScript errors, HTMX updates, Alpine.js behaviour or visual appearance, because no browser runs the page. Those are simply outside the reach of an HTTP test. For now, we prove the server side through HTTP.
</details>

<details>
<summary>
Use FastAPI's test client, which is built on the httpx library, to send requests to the application from pytest.
Create a fixture in `tests/conftest.py` that creates a temporary SQLite database with the application's schema, points the application at that database, provides a test client, provides the database connection so tests can check what was stored and removes the temporary database when the test finishes.
Write tests that request the homepage and check the status code and a known heading, submit the registration form with valid information and check that the response is successful and the record exists in the temporary database, submit invalid information and check that an error is reported and no record is saved, request the user list and check that a known record appears in the response and request an HTMX fragment endpoint and check that the response contains the fragment rather than a complete page.
Explain `client.get` and `client.post`, how form data is passed, and how redirects are followed or checked.
Explain why each test should create the data it needs instead of depending on tests that ran earlier.
</summary>

---

Start with the fixtures in `tests/conftest.py`:

```python
import sqlite3

import pytest
from fastapi.testclient import TestClient

from app import database
from app.main import app

SCHEMA = """
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE
);
"""

@pytest.fixture
def temp_db(tmp_path):
    path = tmp_path / "test.db"
    connection = sqlite3.connect(path)
    connection.row_factory = sqlite3.Row
    connection.executescript(SCHEMA)
    connection.commit()

    original = database.DATABASE_PATH
    database.DATABASE_PATH = str(path)
    try:
        yield connection
    finally:
        database.DATABASE_PATH = original
        connection.close()

@pytest.fixture
def client(temp_db):
    with TestClient(app) as test_client:
        yield test_client
```

`tmp_path` is a pytest fixture that gives each test its own temporary folder, so two tests never share a database file. `temp_db` creates the schema, saves the application's original database path, points it at the temporary file and restores it afterwards. `client` builds the test client on top of that database. This code assumes your database module exposes `DATABASE_PATH` and reads it whenever it opens a connection; if your project uses a different name, change that one line.

Now the tests:

```python
def test_home_page(client):
    response = client.get("/")
    assert response.status_code == 200
    assert "Welcome" in response.text

def test_register_saves_user(client, temp_db):
    response = client.post(
        "/register",
        data={"name": "Harper", "email": "harper@example.com"},
        follow_redirects=False,
    )
    assert response.status_code in (200, 303)

    rows = temp_db.execute(
        "SELECT name FROM users WHERE email = ?",
        ("harper@example.com",),
    ).fetchall()
    assert len(rows) == 1
    assert rows[0]["name"] == "Harper"

def test_register_rejects_invalid_email(client, temp_db):
    response = client.post(
        "/register",
        data={"name": "Harper", "email": "not-an-email"},
    )
    assert response.status_code in (200, 400, 422)
    assert "valid email" in response.text.lower()
    count = temp_db.execute("SELECT COUNT(*) FROM users").fetchone()[0]
    assert count == 0

def test_user_list_shows_known_user(client, temp_db):
    temp_db.execute(
        "INSERT INTO users (name, email) VALUES (?, ?)",
        ("Sam", "sam@example.com"),
    )
    temp_db.commit()
    response = client.get("/users")
    assert response.status_code == 200
    assert "sam@example.com" in response.text

def test_user_rows_fragment_is_not_a_full_page(client, temp_db):
    temp_db.execute(
        "INSERT INTO users (name, email) VALUES (?, ?)",
        ("Sam", "sam@example.com"),
    )
    temp_db.commit()
    response = client.get("/users/rows")
    assert response.status_code == 200
    assert "sam@example.com" in response.text
    assert "<html" not in response.text.lower()
```

`client.get(path)` sends an HTTP GET; `client.post(path, data=...)` sends a POST with **form-encoded** fields, exactly as a browser form would. The `data` dictionary keys must match the form field names. `response.text` is the response body; `response.status_code` is the three-digit result. By default the test client follows redirects, so add `follow_redirects=False` when you want to inspect the 303 itself.

Each test creates the data it needs. None depends on a test that ran earlier, so any test can run alone or in any order. When every one of these passes, the server-side behaviour is verified.
</details>

<details>
<summary>
Run the client-server tests with pytest and explain how to read passed and failed results.
Explain the expected result for each test.
Help me diagnose common failures: a 404 means the route path or HTTP method is wrong, a 422 means the form field names or expected data types do not match, a 500 means the application raised an error; read the traceback, a database error means the temporary database was not created or the application is still using the real database and a test that passes alone but fails with others probably depends on shared state.
Confirm that every route works through HTTP before adding browser tests.
</summary>

---

From the project root, run:

```bash
pytest -q
```

pytest finds the test files, runs each test function and prints one result per test. In compact mode a dot means passed; `F` means failed; `E` means an error occurred while setting up the test. The summary line reports how many passed and failed. For a more detailed report, run `pytest -q -vv` or name one test: `pytest tests/test_routes.py::test_register_saves_user -vv`.

Expected results, test by test:

- **Homepage**: 200 and the word `Welcome` present.
- **Valid registration**: 200 or 303, and exactly one matching row in the temporary database.
- **Invalid registration**: an error status or message, and zero rows.
- **User list**: 200 and the inserted email visible.
- **HTMX fragment**: 200, the record visible and no `<html` tag in the body.

When a test fails, read the report from the bottom up. The last line names the assertion that failed, for example `assert 404 == 200`; the lines above show the request and the response body.

Common failures:

- **404**: the path or method is wrong. Check the route decorator and whether the test used `client.get` when the route expects POST.
- **422**: the form field names or types do not match the route's parameters. Compare the `data` keys with the function signature.
- **500**: the application raised an exception. The traceback in the test output points to the Python line.
- **Database error**: the temporary database was not created, the schema is missing, or the application still uses the real database. Verify the fixture changed the path the application reads.
- **Passes alone, fails in the suite**: shared state. Give the test its own data and its own temporary database.

After the suite passes, the real `database/app.db` should be unchanged. When every route has been exercised through HTTP, the browser tests in the next section can build on this foundation.
</details>

### Section 98: Driving the browser from Python with Playwright

<details>
<summary>
Explain browser automation: a Python program controls a real browser, which sends real requests to our running FastAPI application and runs the page's HTML, CSS, HTMX and Alpine.js.
Introduce Playwright, a modern, widely used browser automation library with a Python API. Explain that it can drive Chromium, Firefox and WebKit.
Explain the difference between the HTTP tests from the previous section and browser tests: HTTP tests never run JavaScript; browser tests see what a user sees.
Introduce browser, page, locator, action, expectation, headless mode and auto-waiting.
Explain why browser tests are slower and more fragile than HTTP tests, and why they should be reserved for behaviour that only a browser can verify: HTMX updates, Alpine.js interactions, JavaScript errors and visible layout.
Explain why waiting for a condition is better than sleeping for a fixed number of seconds.
Explain that the application server must be running while the browser tests run.
</summary>

---

**Browser automation** means using a program to control a real browser. The program opens a browser, types into fields, clicks buttons, reads text and takes screenshots, just as a person would. Because the browser is real, it runs the page's HTML, CSS, JavaScript, HTMX and Alpine.js — including code that only takes effect after the server responds.

**Playwright** is a browser automation library with a Python API. It can drive **Chromium** (the engine behind Chrome and Edge), **Firefox** and **WebKit** (the engine behind Safari). A test can run in any of them, which helps catch browser differences.

The HTTP tests from the previous section never run JavaScript. They send requests to FastAPI and inspect the responses. A browser test sees what a user sees: the rendered page, the applied styles, the running scripts, the HTMX swaps and the Alpine.js state. That is a different kind of evidence, not just a more expensive version of the same evidence.

The vocabulary:

- **Browser**: the automated browser instance Playwright launches.
- **Page**: one tab inside it. `page.goto(address)` navigates that tab.
- **Locator**: a description of an element, such as "the button named Register" or "the field labelled Email." Playwright finds the element when it needs it rather than when the locator is written.
- **Action**: something the test does — fill, click, press a key, select an option.
- **Expectation**: an assertion that waits until it is true, such as "this text is visible."
- **Headless mode**: the browser runs without a visible window. It is faster and suits automated runs; `--headed` shows the window so you can watch.
- **Auto-waiting**: Playwright waits for an element to be ready before acting and for an assertion to become true before failing. This removes most fixed sleeps.

Browser tests are slower and more fragile than HTTP tests because they depend on rendering, timing, layout and JavaScript. Reserve them for what only a browser can verify: HTMX updates, Alpine.js interactions, JavaScript errors and visible layout. Do not use them to re-test validation rules that HTTP tests already cover.

Waiting for a condition also beats `time.sleep(5)`. A fixed sleep wastes time when the page is fast and fails anyway when the machine is slow. A waiting expectation checks repeatedly until the condition holds or a timeout expires, so it is both faster and more reliable.

Finally, the application server must be running while the browser tests run. Playwright drives a browser to a URL; if nothing is listening there, every test fails with a connection error.
</details>

<details>
<summary>
Install Playwright and its pytest plugin, and install the Chromium browser.
Start the FastAPI application on a known local port in a separate terminal.
Create a test file that uses Playwright's `page` fixture.
Write tests that open the homepage and check that the main heading is visible and the response status is 200, fill in and submit the registration form, then check that the new user appears in the page without a full reload, use the search box and check that the displayed rows update, open and close an Alpine.js dropdown or modal and check that the browser console reports no JavaScript errors.
Use Playwright locators such as `get_by_role`, `get_by_label` and `get_by_text`, and auto-waiting expectations instead of fixed sleeps.
Add a screenshot or trace on failure so a failed test shows what the browser saw.
Explain every new import, fixture and command.
</summary>

---

Install the tools:

```bash
python -m pip install playwright pytest-playwright
python -m playwright install chromium
```

`playwright` is the automation library. `pytest-playwright` adds the `page` fixture and the `--headed` option so pytest can drive a browser. The second command downloads the Chromium browser itself; the library alone cannot launch a browser without it.

Start the application in a separate terminal and leave it running:

```bash
python -m uvicorn app.main:app --port 8000
```

Now create `tests/test_browser.py`:

```python
import uuid

from playwright.sync_api import expect

BASE_URL = "http://127.0.0.1:8000"


def register_user(page, name, email):
    page.goto(BASE_URL + "/register")
    page.get_by_label("Name").fill(name)
    page.get_by_label("Email").fill(email)
    page.get_by_role("button", name="Register").click()
    expect(page.get_by_text(email)).to_be_visible()


def test_home_page(page):
    response = page.goto(BASE_URL + "/")
    assert response.status == 200
    expect(page.get_by_role("heading", level=1)).to_be_visible()


def test_registration_adds_user_without_full_reload(page):
    email = f"harper-{uuid.uuid4().hex[:8]}@example.com"

    page.goto(BASE_URL + "/register")
    page.evaluate("window.marker = 'still-here'")

    page.get_by_label("Name").fill("Harper")
    page.get_by_label("Email").fill(email)
    page.get_by_role("button", name="Register").click()

    expect(page.get_by_text(email)).to_be_visible()
    assert page.evaluate("window.marker") == "still-here"


def test_search_updates_rows(page):
    email = f"harper-{uuid.uuid4().hex[:8]}@example.com"
    register_user(page, "Harper", email)

    page.goto(BASE_URL + "/users")
    page.get_by_label("Search").fill("Harper")
    expect(page.get_by_text(email)).to_be_visible()


def test_dropdown_opens_and_closes(page):
    page.goto(BASE_URL + "/")
    button = page.get_by_role("button", name="Menu")
    button.click()
    menu = page.get_by_role("menu")
    expect(menu).to_be_visible()
    button.click()
    expect(menu).to_be_hidden()


def test_no_javascript_errors(page):
    failures = []
    page.on("pageerror", lambda error: failures.append(str(error)))
    page.on(
        "console",
        lambda message: failures.append(message.text)
        if message.type == "error"
        else None,
    )
    page.goto(BASE_URL + "/")
    page.wait_for_load_state("networkidle")
    assert failures == []
```

What each new piece means:

- `import uuid` lets us generate a different email on every run, so repeated test runs do not collide on a unique-email rule.
- `from playwright.sync_api import expect` imports the waiting assertion helper. The `page` fixture is supplied by `pytest-playwright`; no import is needed for it.
- `BASE_URL` is the address of the server you started.
- `register_user` is a helper, not a test, because its name does not start with `test_`.
- `page.goto` returns the main response; `.status` is its HTTP status code.
- `get_by_label("Name")` finds the input associated with the visible label **Name**. This is why proper labels mattered in the accessibility section.
- `get_by_role("button", name="Register")` finds the button by its accessible role and name.
- `get_by_text(email)` finds visible text. `expect(...).to_be_visible()` waits until it appears.
- `page.evaluate` runs JavaScript in the page and returns the result. A full page reload clears `window.marker`, so checking it afterwards proves the update happened without a reload.
- `page.on("pageerror", ...)` records uncaught JavaScript exceptions; `page.on("console", ...)` records console messages, and we keep only errors.
- `wait_for_load_state("networkidle")` waits until network activity has settled before checking the error list.

Adjust the locator names to match your markup. If your dropdown is not marked with `role="menu"`, give it an appropriate role or locate it by a stable id. Run:

```bash
pytest tests/test_browser.py -q
pytest tests/test_browser.py -q --headed
pytest tests/test_browser.py -q --tracing=retain-on-failure --screenshot=only-on-failure
```

The first run is headless. `--headed` shows the browser so you can watch. The tracing and screenshot options save evidence when a test fails; open a trace with `playwright show-trace` followed by the `.zip` path printed in the test output.
</details>

<details>
<summary>
Run the browser tests headless and with a visible browser (`--headed`) so I can watch what happens.
Explain the expected result of each test.
Help me diagnose common failures: "Executable doesn't exist" means the browser was not installed, a connection error means the FastAPI server is not running or the port is wrong, a timeout usually means the locator is wrong or the page did not update as expected, a stale element or wrong text usually means the test is reading the page before the server response has been applied and a test that passes alone but fails with others probably shares database state or uses a fixed port.
Open the trace viewer or a screenshot to inspect a failure.
Explain the difference between a real application bug and a timing problem in the test.
Confirm that the browser tests cover the interactions that HTTP tests cannot.
</summary>

---

Run the suite twice: once headless and once with a visible browser.

```bash
pytest tests/test_browser.py -q
pytest tests/test_browser.py -q --headed
```

In headless mode you see only the results. With `--headed`, Chromium opens and you can watch the form being filled, the search being typed and the menu opening and closing. The sequence should look like a person using the application, with no unexplained pauses.

Expected results, test by test:

- **Home page**: 200, and the level-one heading visible.
- **Registration**: the new email appears after the click, and the marker survives, proving there was no full reload.
- **Search**: the row containing the unique email remains visible after typing in the search field.
- **Dropdown**: the menu is visible after the first click and hidden after the second.
- **Console errors**: the collected list is empty.

Common failures and their likely causes:

- **"Executable doesn't exist"**: the browser binary is missing. Run `python -m playwright install chromium`.
- **Connection refused or a navigation error**: the FastAPI server is not running, or the port in `BASE_URL` differs from the port you started.
- **Timeout waiting for an element**: the locator is wrong, the element is hidden, or the page never updated. Check the visible text, the label text and the accessible role.
- **Stale element or wrong text**: the test read the page before the server response arrived. Use an `expect(...)` assertion or wait for the relevant element rather than adding a sleep.
- **Passes alone but fails with others**: the tests share database state or a fixed user email. Use a unique email per run and avoid depending on rows created by another test.

When something fails, open the trace or screenshot produced by the run. The trace shows the page at each step, the network requests and the console messages, which usually makes the cause obvious. Compare what the test expected with what the browser actually saw.

Distinguish two kinds of failure. A **real bug** means the application behaves incorrectly for a user: the button does nothing, the record is not saved, the wrong message appears. A **timing problem** means the application is correct but the test checked too early or looked in the wrong place; fix the waiting or the locator. Do not "fix" a real bug by adding a sleep.

Finally, confirm the coverage: the HTTP tests already prove routes, form handling, validation, status codes and database changes. The browser tests must prove the rest — HTMX updates, Alpine.js interactions, JavaScript errors and visible layout. Together they cover the application; neither alone is enough.
</details>

### Section 99: Understanding hosting

<details>
<summary>
Explain web application hosting.
Introduce servers, hosting providers, public addresses and deployment.
Explain the difference between running an application on my computer and making it available to other people.
</summary>

---

Running the application on your computer and hosting it are different jobs, even though the same code runs in both cases.

On your computer, Uvicorn listens on `127.0.0.1:8000`. That address is the **loopback address**: it means "this machine only." Another device cannot reach it, because the request never leaves the computer. Your home router also hides your machine behind **network address translation**, so even your public-facing address does not route to port 8000. Laptops sleep, addresses change and no one has configured a domain name or a certificate.

**Hosting** means renting a computer that is always on, connected to the public internet, and configured to run your application. The company that provides it is a **hosting provider**. The rented computer is a **server**, often a **virtual machine** or a managed **instance** rather than physical hardware. It has a **public address** — an IP address, usually behind a friendly **domain name** — so anyone can reach it. **Deployment** is the process of putting your code there, installing its dependencies, setting its configuration, starting it and keeping it running.

The path for a visitor becomes:

```text
browser -> DNS finds the address -> provider network -> server
        -> Uvicorn -> FastAPI -> SQLite -> response
```

A hosted application also needs things your laptop did not: HTTPS so the session cookie is protected, a persistent place for `database/app.db`, environment variables for secrets, logs you can read, a way to restart after a crash, and backups. Hosting does not remove the need to understand the application; it adds responsibilities around it. The next answer compares beginner-friendly options.
</details>

<details>
<summary>
Research a beginner-friendly hosting option that supports Python and FastAPI.
Explain the requirements and costs before recommending a deployment approach.
Do not assume I understand server administration.
</summary>

---

Here is the vocabulary first, then the requirements, then a recommendation.

- **Instance**: one rented computer running your application. You do not manage the operating system.
- **Build command**: what the provider runs after copying your code, usually `pip install -r requirements.txt`.
- **Start command**: what the provider runs to launch the app, usually Uvicorn.
- **Environment variable**: a named setting supplied outside the code, such as `SECRET_KEY`.
- **Persistent disk** (also called a **volume**): storage that survives a restart and a redeploy. Without one, the filesystem is **ephemeral** and `database/app.db` disappears.
- **Region**: the data centre's location. Choose one near your users.
- **Spin-down**: a free service sleeping after inactivity. The next request wakes it, which takes seconds.
- **TLS/HTTPS**: the certificate and encryption that protect cookies and passwords in transit.

The application's requirements are modest: Python 3.11 or newer, a build command that installs `requirements.txt`, a start command of `uvicorn app.main:app --host 0.0.0.0 --port $PORT`, HTTPS, environment variables, readable logs, automatic restart, and a persistent disk mounted somewhere such as `/var/data` for SQLite. Docker is not required; a managed Python service is enough.

Beginner-friendly options, with indicative costs that you should confirm on the provider's pricing page:

| Option | Typical cost | Administration | SQLite fit |
|---|---|---|---|
| Render | Free tier; paid web service roughly $7/month plus disk | Low: connect a Git repository | Good with a paid persistent disk |
| Railway | Usage-based, roughly $5/month of starter usage | Low | Good with a volume |
| Fly.io | Pay-as-you-go, a few dollars plus volume | Medium: CLI and container concepts | Good with a volume |
| VPS (Hetzner, DigitalOcean) | Roughly $5/month | High: Linux, Nginx, systemd, certificates | Good, but you run everything |

The free Render tier is fine for a demo, but it spins down and its filesystem is ephemeral, so a SQLite record will vanish on redeploy. That is not a hosting bug; it is the free tier behaving as advertised.

**Recommendation: Render, paid web service with a persistent disk.** It accepts a Git repository, builds and starts the app, terminates HTTPS, stores secrets as environment variables, shows logs in the browser and survives restarts. You still learn deployment, but you do not first have to learn server administration. Expect roughly $7–10 per month including a small disk, plus an optional domain name of about $10–20 per year. If you cannot pay, use Railway's starter allowance or run Render's free tier for practice while keeping a local backup.

Before signing up, confirm four things: the supported Python version, whether the plan includes a persistent disk, whether the service sleeps, and where the logs appear. If any answer is unclear, choose another provider; all four are basic requirements for this application.
</details>

<details>
<summary>
Explain how to verify that a hosted application is accessible through its public address.
Describe how to distinguish a successful deployment from a server error.
</summary>

---

Start with the address the provider gave you, for example `https://webonomicon.onrender.com`.

**1. Does the name resolve?** From a terminal:

```bash
curl -i https://webonomicon.onrender.com/
```

Expected: a response within a few seconds, starting with `HTTP/2 200` or `HTTP/1.1 200 OK`, followed by headers and HTML. A message such as `Could not resolve host` means DNS is wrong or the service does not exist.

**2. Is the content correct?** The body should contain a heading or phrase you recognise, for example `Webonomicon` and a link to **Log in**. A 200 with a provider's "welcome" page usually means the service is not running your app.

**3. Check from outside your network.** Open the address on a phone with Wi-Fi off. This rules out a local hosts file, a cached page or a proxy on your computer.

**4. Check HTTPS.** Expected: a padlock and no certificate warning. If the browser warns, the certificate is not active; do not enter credentials.

**5. Check more than one route.** `/`, `/login` and `/users` should each return either the expected page or a deliberate redirect. Test a missing path such as `/nope`; a 404 proves routing is alive.

**6. Read the provider's logs.** Expected: a startup line naming Uvicorn and the port, then one line per request. The port must match what the platform expects, usually the value of `$PORT`.

**7. Distinguish the status codes.**

- **200**: request handled; check the body.
- **301, 302, 303**: a redirect; expected after login or for a private page. Follow `Location`.
- **401 or 403**: the app is running; permissions refused the request.
- **404**: the app is running; the path or static file is wrong.
- **500**: the app received the request and raised an exception; read the traceback in the logs.
- **502 or 503**: the platform could not reach a healthy app. Common causes are a crash at startup, the wrong port, the app bound to `127.0.0.1` instead of `0.0.0.0`, or a free instance still waking.
- **504**: the app took too long or never answered.

A **successful deployment** answers with the expected status and content, from another network, over HTTPS, with a clean log line. A **server error** either never reaches the app (502/503, no request in the log) or reaches it and fails (500 with a traceback). That distinction tells you whether to fix the platform configuration or the Python code.
</details>

### Section 100: Preparing for production

<details>
<summary>
Explain the difference between development and production configuration.
Introduce secret keys, environment variables, database file locations, logging and error handling.
</summary>

---

**Development** is the mode you use while building. **Production** is the mode other people use. The code is the same; the settings, the safety margins and the visibility are different.

| Concern | Development | Production |
|---|---|---|
| Reload on code change | `--reload` on | off |
| Error details in the browser | helpful | never |
| Secret key | a placeholder is tolerable | a long random value from the environment |
| Database path | `database/app.db` relative to the project | an absolute path on a persistent disk |
| Cookies | `Secure` off so plain HTTP works | `Secure` on under HTTPS |
| Log level | verbose | informative, without secrets or personal data |
| Number of workers | one | one for SQLite, or a deliberate plan |

An **environment variable** is a name/value pair supplied by the operating system or the hosting provider, read with `os.environ.get`. It lets the same code receive different settings on your laptop and on the server. A `.env` file is a convenience for local development; it is not a mechanism for production, and it must never be committed.

The **secret key** signs the session cookie. If it leaks, an attacker can forge a cookie that claims to be another user, including an administrator. Generate it randomly, store it only in the environment, and replace it if it is exposed; replacing it invalidates every session, which is the safe outcome.

The **database location** is a production decision, not a detail. A relative path is resolved from the process's working directory, which is not guaranteed on a host. More importantly, many platforms give the application an **ephemeral filesystem**: files written there disappear on the next deploy. SQLite must live on a **persistent disk**, whose mount path you pass in as `DATABASE_PATH`.

**Logging** is how you see the server after it leaves your laptop. Log startup, the database path (not the secret key), requests at a modest level and errors with tracebacks. Never log passwords, password hashes, session cookies or secret values. Logs are often retained and shared.

**Error handling** is the difference between "Something went wrong" and a stack trace with file paths and configuration. Expected failures — a duplicate email, a missing record — get a friendly message and the right status code. Unexpected failures get a generic 500 page for the visitor and a full traceback in the log. Showing the traceback to the visitor leaks internals; hiding it from the log leaves you blind.
</details>

<details>
<summary>
Prepare our application for deployment.
Review settings, static files, database locations, secure cookies and application startup.
Do not introduce Docker or additional infrastructure unless it is required.
</summary>

---

Eight small changes make the application production-ready: configuration that fails fast, an absolute database path, startup checks, a lifespan hook, static files mounted from an absolute path, cookie settings, logging with a generic error handler, and a health check.

**1. Configuration.** Replace `app/config.py` with:

```python
import os
from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent
APP_ENV = os.environ.get("APP_ENV", "development")
IS_PRODUCTION = APP_ENV == "production"

DATABASE_PATH = os.environ.get(
    "DATABASE_PATH",
    str(BASE_DIR / "database" / "app.db"),
)

SECRET_KEY = os.environ.get("SECRET_KEY")
if not SECRET_KEY:
    if IS_PRODUCTION:
        raise RuntimeError("SECRET_KEY must be set in production")
    SECRET_KEY = "dev-only-change-me"

COOKIE_SECURE = os.environ.get(
    "COOKIE_SECURE", "1" if IS_PRODUCTION else "0"
) == "1"
```

`BASE_DIR` is computed from the file's own location, so it does not depend on the working directory. The secret check fails at import time in production rather than silently using a known placeholder. The cookie is `Secure` by default in production and relaxed only for local HTTP.

**2. Database location and startup.** In `app/database.py`, add:

```python
from pathlib import Path


def ensure_database():
    path = Path(DATABASE_PATH)
    path.parent.mkdir(parents=True, exist_ok=True)
    connection = get_connection()
    try:
        connection.execute("PRAGMA journal_mode=WAL")
        connection.execute("PRAGMA busy_timeout = 5000")
        connection.execute(
            """
            CREATE TABLE IF NOT EXISTS users (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL,
                email TEXT NOT NULL UNIQUE,
                password_hash TEXT,
                is_admin INTEGER NOT NULL DEFAULT 0,
                created TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
            )
            """
        )
        connection.commit()
    finally:
        connection.close()
```

`mkdir` creates the mounted folder if the platform has not. `CREATE TABLE IF NOT EXISTS` makes the first deploy self-contained; it does not migrate an existing table, so later schema changes still need an explicit migration. WAL lets readers continue while one writer works, and `busy_timeout` waits briefly instead of failing immediately with `database is locked`.

**3. Lifespan.** In `app/main.py`:

```python
import logging
from contextlib import asynccontextmanager

from fastapi import FastAPI

from app import database
from app.config import APP_ENV, DATABASE_PATH

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s %(levelname)s %(name)s %(message)s",
)
logger = logging.getLogger("webonomicon")


@asynccontextmanager
async def lifespan(app: FastAPI):
    database.ensure_database()
    logger.info("Starting in %s mode; database at %s", APP_ENV, DATABASE_PATH)
    yield


app = FastAPI(lifespan=lifespan)
```

Replace the existing `app = FastAPI()` line with this block, keeping the routes and middleware definitions below it. The startup block runs once before the server accepts requests. If the database cannot be opened, the process fails immediately and the platform shows the traceback; that is better than accepting traffic and failing on the first request. The log names the mode and path but never the secret.

**4. Static files.** Mount the folder with an absolute path:

```python
from fastapi.staticfiles import StaticFiles
from app.config import BASE_DIR

app.mount(
    "/static",
    StaticFiles(directory=str(BASE_DIR / "app" / "static")),
    name="static",
)
```

The page must refer to `/static/css/app.css`, starting with a slash. A relative `static/...` breaks on nested routes such as `/users/7/edit`. If the stylesheet still 404s, check the mount path and the URL in the layout.

**5. Cookies and sessions.** Keep the `SessionMiddleware` settings from Section 93; the only change is that `https_only=COOKIE_SECURE` now follows the environment. In production, `COOKIE_SECURE=1`; the platform terminates HTTPS and forwards the request to Uvicorn. Do not set `Secure` off to "make login work" on a hosted site; fix the HTTPS route instead.

**6. Errors.** Add:

```python
from fastapi import Request
from fastapi.responses import PlainTextResponse


@app.exception_handler(Exception)
async def unexpected_error(request: Request, exc: Exception):
    logger.exception(
        "Unhandled error on %s %s", request.method, request.url.path
    )
    return PlainTextResponse(
        "Something went wrong. Please try again.",
        status_code=500,
    )
```

The visitor gets no file paths, SQL or configuration. The log gets the full traceback, which is what you need to fix it. Expected failures such as a duplicate email keep their own 400 responses and friendly messages.

**7. Health check.** Add a route the platform can probe:

```python
@app.get("/health")
def health():
    connection = database.get_connection()
    try:
        connection.execute("SELECT 1").fetchone()
    finally:
        connection.close()
    return {"status": "ok"}
```

**8. Dependencies and start command.** Pin what you deployed:

```bash
python -m pip freeze > requirements.txt
```

Start with:

```bash
uvicorn app.main:app --host 0.0.0.0 --port ${PORT:-8000}
```

`0.0.0.0` listens on every interface; `127.0.0.1` is unreachable from the platform's proxy. Omit `--reload`. Keep one worker while SQLite is the database; multiple worker processes would each hold their own writer and increase contention. No Docker is required.
</details>

<details>
<summary>
Run the application using production-like settings.
Verify that secrets are not exposed, errors are handled appropriately and the database is stored in the intended persistent location.
</summary>

---

Rehearse production locally with an explicit, throwaway data directory.

**1. Start in production mode.**

```bash
mkdir -p /tmp/webonomicon-prod
python -c "import secrets; print(secrets.token_hex(32))"
export APP_ENV=production
export SECRET_KEY="<paste the value printed above>"
export DATABASE_PATH="/tmp/webonomicon-prod/app.db"
export COOKIE_SECURE=0
uvicorn app.main:app --host 127.0.0.1 --port 8001
```

Expected: a startup line naming `production` and the absolute database path, then `Uvicorn running on http://127.0.0.1:8001`. Leave this server running. Open a second terminal, run the same four `export` lines with the same values, and use that terminal for the checks. `COOKIE_SECURE=0` is a local exception because this rehearsal uses plain HTTP; the real deployment must use `1` behind HTTPS. The database file and its `-wal` file appear under `/tmp/webonomicon-prod/`.

**2. Prove the secret is required.**

```bash
env -u SECRET_KEY APP_ENV=production uvicorn app.main:app --port 8002
```

Expected: `RuntimeError: SECRET_KEY must be set in production`, and the process exits. If it starts, the fail-fast check is missing. `env -u` removes the variable for this one command, leaving the value in your shell for the next check.

**3. Prove the secret is not exposed.** With the first server running:

```bash
curl -s http://127.0.0.1:8001/ | grep -i "dev-only-change-me"
curl -s http://127.0.0.1:8001/ | grep -F "$SECRET_KEY"
```

Expected: no output and exit status 1 for both. View Source in the browser; the secret must not appear in HTML, JavaScript or a URL. The session cookie is signed with the key, but the key itself is not in the cookie.

**4. Prove errors are handled.** Stop the server, temporarily add a route that raises:

```python
@app.get("/boom")
def boom():
    raise RuntimeError("deliberate test error")
```

Start the server again with the same command. Request `/boom`. Expected: status 500 with only **Something went wrong. Please try again.** in the browser, and a full traceback in the terminal. Remove the route and restart after the check. If the browser shows the traceback, the error handler is not registered.

**5. Prove the database is in the intended place.** Register a user, then check:

```bash
ls -l /tmp/webonomicon-prod/app.db
```

Expected: the file exists, is non-empty and is the one the startup log named. Stop the server with Ctrl+C and start it again with the same environment. Expected: the account still exists. A relative path or a different working directory would have produced a second, empty database elsewhere.

**6. Check cookies and static files.** Start a second server in another terminal with `COOKIE_SECURE=1`:

```bash
COOKIE_SECURE=1 uvicorn app.main:app --port 8002
```

Wait for the startup line, then inspect the response headers for `GET /login`:

```bash
curl -i http://127.0.0.1:8002/login | grep -i "set-cookie"
```

Expected: `Secure`, `HttpOnly` and `SameSite=Lax` on the session cookie. Over plain HTTP a browser will now withhold that cookie, so login will not persist; that is the correct behaviour and the reason production needs HTTPS. Also request `/static/css/app.css`; expected 200 with a CSS content type.

**Common errors:** startup `RuntimeError` means the secret is missing; a cookie that never returns means `Secure` over HTTP; data that disappears after restart means an ephemeral path or the wrong `DATABASE_PATH`; a 502 on the host usually means the process is bound to `127.0.0.1` or the wrong `$PORT`; a static 404 means the mount path or the `/static/...` URL is wrong.

Success: startup fails without a secret, the secret appears nowhere in the response, `/boom` is generic in the browser and detailed in the log, and the record survives a restart in the intended directory.
</details>

### Section 101: Deployment and backups

<details>
<summary>
Explain how deployment works and why a database backup is important.
Explain SQLite's strengths and limitations, particularly around simultaneous writes and storage persistence on hosting services.
</summary>

---

**Deployment** is the repeatable process of moving a version of the application to the server, installing its dependencies, supplying its configuration, starting it and checking that it serves requests. A deployment is not a one-time event: every fix and feature repeats it, and each repeat risks the data.

That is why **backups** matter. A backup is a copy of the database taken at a known moment, stored somewhere other than the original. It protects against a mistaken `DELETE`, a failed migration, a corrupted file, a lost disk and a provider outage. A backup you have never restored is only a hope; the restore procedure must be tested. A common rule is three copies, on two kinds of storage, with one off-site. The copy must not sit only on the same disk as the original.

SQLite's strengths fit this application well:

- **Zero administration.** No database server to install, configure or patch.
- **One file.** `database/app.db` is the entire database, which makes copying and inspecting easy.
- **Transactions.** Writes are atomic; a crash does not leave half a record.
- **Fast reads.** For a small application, queries are effectively local file reads.

Its limitations matter on a host:

- **One writer at a time.** Writes serialize. Under concurrent writes, callers may see `database is locked`. WAL mode and a busy timeout help; they do not make SQLite a multi-writer server.
- **No network access.** Two instances cannot share one file safely. Run one instance and one worker, or move to PostgreSQL when you need to scale out.
- **Storage is the application's responsibility.** Many platforms use an ephemeral filesystem, so a database written next to the code vanishes on redeploy. It must live on a persistent disk, and that disk must be backed up separately.
- **File-copy backups can be inconsistent** while writes are in flight. Use SQLite's backup API or `.backup`, not `cp`, or stop writes first.

For one small instance with modest traffic, these trade-offs are reasonable. The deployment plan must state where the file lives, how it is backed up and how it is restored.
</details>

<details>
<summary>
Guide me through deploying our application.
Set up an appropriate persistent location for the SQLite database and document how to back it up and restore it.
</summary>

---

The example uses Render; the same steps apply to any provider with a persistent disk.

**1. Deploy.** Push the project to a Git repository the provider can read. Create a Web Service from that repository with:

- **Runtime:** Python 3.11 or newer.
- **Build command:** `pip install -r requirements.txt`
- **Start command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
- **Health check path:** `/health`

Do not add Docker. The managed runtime already provides Python and a process manager.

**2. Create the disk.** Add a persistent disk of about 1 GB mounted at `/var/data`. The mount path is the folder that survives deploys; everything outside it is temporary.

**3. Set the environment.**

```text
APP_ENV=production
SECRET_KEY=<the 64-character value from secrets.token_hex(32)>
DATABASE_PATH=/var/data/app.db
COOKIE_SECURE=1
```

Enter the secret in the provider's dashboard, not in the repository. `COOKIE_SECURE=1` requires HTTPS, which the platform provides.

**4. Deploy and check.** The first start runs `ensure_database()`, creates `/var/data/app.db` and the `users` table, and logs the path. Expected: the health check returns 200, `/` renders, and `/login` loads. If the log says the database is read-only, the disk is not mounted at the path in `DATABASE_PATH`.

**5. Back up.** Create `scripts/backup.py`:

```python
import os
import sqlite3
from datetime import datetime, timezone
from pathlib import Path

source_path = Path(os.environ["DATABASE_PATH"])
backup_dir = Path(
    os.environ.get("BACKUP_DIR", source_path.parent / "backups")
)
backup_dir.mkdir(parents=True, exist_ok=True)

stamp = datetime.now(timezone.utc).strftime("%Y%m%d-%H%M%S")
target_path = backup_dir / f"app-{stamp}.db"

source = sqlite3.connect(source_path)
target = sqlite3.connect(target_path)
try:
    source.backup(target)
finally:
    target.close()
    source.close()

print(f"Wrote {target_path}")
```

`Connection.backup` uses SQLite's online backup API: it copies a consistent snapshot even while the application is running. Do not use `cp`; a file copy taken mid-write can be inconsistent. Run it manually once and confirm the file is non-empty. On Render, add a Cron Job that runs `python scripts/backup.py` daily and attaches the same disk; if your plan cannot attach a disk to a job, run the script from a scheduled task that can reach the disk.

**6. Get one copy off the machine.** A backup on the same disk as the database does not survive losing that disk. Download the newest file weekly, or copy it to object storage. Keep at least fourteen daily files on the disk and delete older ones. A backup contains password hashes and personal data: store it encrypted, restrict access and never commit it.

**7. Document restore.** Add an **Operations** section to the project README:

```text
Database: /var/data/app.db (persistent disk)
Backups: /var/data/backups/app-YYYYmmdd-HHMMSS.db, daily at 03:00 UTC
Retention: 14 days on disk; one weekly copy off-site
Owner: <name>

Restore:
1. Announce a maintenance window and stop the web service.
2. Choose a backup and verify it:
   sqlite3 /var/data/backups/app-YYYYmmdd-HHMMSS.db "PRAGMA integrity_check;"
   Expected: ok
3. Copy it into place and remove stale sidecar files:
   cp /var/data/backups/app-YYYYmmdd-HHMMSS.db /var/data/app.db
   rm -f /var/data/app.db-wal /var/data/app.db-shm
   chmod 600 /var/data/app.db
4. Start the service and check /health.
5. Log in and confirm a known record and its created date.
6. Record the restore in the operations log.
```

Removing `app.db-wal` and `app.db-shm` is essential: a stale write-ahead log belongs to the old database and can corrupt or mask the restored one. Restore into a safe environment first, as the next answer describes. Success: a backup exists, its integrity check says `ok`, and the documented restore procedure has been followed at least once without touching production.
</details>

<details>
<summary>
Test the public application.
Create a record, restart or redeploy the application as appropriate, and verify that the record remains available.
Test restoring a backup in a safe environment.
</summary>

---

Three tests: one record survives a restart, one survives a redeploy, and one backup can be restored without touching production.

**1. Create a marker record.** On the public site, log in as the administrator and create a user or record with a unique, date-stamped value, for example `persistence-test-2026-01-15`. Note its id and `created` value from the page. Expected: the record appears immediately.

**2. Restart.** Use the platform's **Restart** action; no new code is deployed. Wait for the health check to pass. Reload the page and search for the marker. Expected: the same id and the same `created` value. A missing record means the database is on an ephemeral path, or `DATABASE_PATH` points somewhere other than the mounted disk.

**3. Redeploy.** Make a small, harmless change, push it and deploy. This replaces the running instance and its temporary filesystem. After the health check passes, search again. Expected: the marker is still present with the same id. If it is gone after a redeploy but survived a restart, the disk is not attached to the new instance.

**4. Produce a backup.** Trigger the backup job or run `python scripts/backup.py` in the platform's job mechanism. Expected: a new file such as `/var/data/backups/app-20260115-030000.db`, a non-zero size and a log line naming it. Download a copy. Confirm the local copy has the same size.

**5. Restore in a safe environment.** Do this on your computer, never over production:

```bash
mkdir -p /tmp/restore-drill
cp ~/Downloads/app-20260115-030000.db /tmp/restore-drill/app.db
sqlite3 /tmp/restore-drill/app.db "PRAGMA integrity_check;"
```

Expected: `ok`. Then start a separate local instance against the copy:

```bash
export APP_ENV=development
export SECRET_KEY="local-drill-key"
export DATABASE_PATH="/tmp/restore-drill/app.db"
export COOKIE_SECURE=0
uvicorn app.main:app --port 8002
```

Log in with an account that exists in the backup and search for the marker. Expected: the record is present and the app works. Create a test record, then delete it; confirm that only the copy changed. Stop the server.

**6. Full restore rehearsal (optional, staging only).** If a staging service exists, stop it, replace its `app.db` with the downloaded backup, remove stale `app.db-wal` and `app.db-shm`, start it and repeat the login and marker checks. Production remains untouched.

**Common errors:** the marker disappears after restart means an ephemeral filesystem; a 502 after restore means the file permissions, path or sidecar files are wrong; `database is locked` during backup means a file copy or a competing writer was used instead of the backup API; an integrity check fails means the chosen file is truncated, so choose the previous day's backup; restored data is old means the wrong file or the wrong instance was used. A changed `SECRET_KEY` logs everyone out, which is expected and not data loss.

Success: the marker survives both restart and redeploy, the backup passes `integrity_check`, and the restore drill works on a copy with production untouched.
</details>

### Section 102: Inherit and repair an existing application

<details>
<summary>
Explain how to approach an unfamiliar codebase: read its documentation, trace one request from route to database to page, find the tests and reproduce a reported bug before changing anything.
</summary>

---

Joining an unfamiliar codebase is an exercise in building a map before moving furniture. Six steps keep the work small and evidence-based.

**1. Read the documentation.** Start with the README, then any `docs/` folder, `requirements.txt` or `pyproject.toml`, `.env.example`, `Makefile` and deployment notes. Look for four answers: how to install, how to run, how to test, and how configuration reaches the app. Note anything ambiguous; it is often where a future bug hides.

**2. Run it as documented.** Follow the instructions exactly before adapting them. Confirm the app starts, the homepage loads and you can log in with the documented credentials. If the documented command fails, that is the first finding, not an obstacle to work around.

**3. Trace one request.** Pick one visible page and follow it end to end. Find the route in `app/main.py` or a router module; note the method, path and handler. Read the handler: what form fields or query parameters it accepts, what it calls in the database layer, what it returns. Then open the data function and read the SQL. Finally open the rendering function — an htpy page, component or template — and find the elements that show the data. Write the chain down, for example `GET /users` → `users_page()` → `database.get_users()` → `pages.users_table()`. That one chain reveals the project's conventions for routing, data access, rendering and errors.

**4. Map the neighbourhood.** List the entry point, the route modules, the database module, the page and component modules, the static assets and the tests. Do not read every file; read the ones the traced request touched, then the files they import.

**5. Find and run the tests.** Run the full suite before changing anything and record the baseline. Open `tests/conftest.py` to see the fixtures and temporary database. Read one unit test, one HTTP test and one browser test. The suite shows what the project believes it does and which layer each belief is tested at.

**6. Reproduce the reported bug.** Use the exact steps and the same starting data. Confirm the difference between expected and actual. If you cannot reproduce it, stop and ask for the missing detail: browser, account, record id or environment. If you can, capture it as a failing test before editing code.

A reproduced bug is a fact; a suspected bug is a hypothesis. Change nothing until the reproduction is reliable. Only then form one hypothesis, change one thing and rerun. The debugging loop is the same one used for original code; the new part is the map you built first.
</details>

<details>
<summary>
Provide a small existing dashboard application with one bug (editing a record saves the wrong row) and no regression test.
Walk through reproducing the bug, tracing it and fixing it.
</summary>

---

Here is the application as its maintainer left it. Create the `database` folder first.

```bash
mkdir -p database
```

`app/database.py`:

```python
import sqlite3

DATABASE_PATH = "database/dashboard.db"


def connect():
    connection = sqlite3.connect(DATABASE_PATH)
    connection.row_factory = sqlite3.Row
    return connection


def list_records():
    connection = connect()
    try:
        return connection.execute(
            "SELECT id, title, status FROM records ORDER BY id"
        ).fetchall()
    finally:
        connection.close()


def get_record(record_id):
    connection = connect()
    try:
        return connection.execute(
            "SELECT id, title, status FROM records WHERE id = ?",
            (record_id,),
        ).fetchone()
    finally:
        connection.close()


def update_record(record_id, title, status):
    connection = connect()
    try:
        connection.execute(
            "UPDATE records SET title = ?, status = ? WHERE id = ?",
            (title, status, record_id),
        )
        connection.commit()
    finally:
        connection.close()
```

`app/pages.py`:

```python
from htpy import (
    body, button, form, h1, head, html, input, link, main,
    option, script, select, table, tbody, td, th, thead, title, tr,
)


def layout(content):
    return html(lang="en")[
        head[
            title["Dashboard"],
            link(
                rel="stylesheet",
                href="https://cdn.jsdelivr.net/npm/chota@0.9.2/dist/chota.min.css",
            ),
            script(src="https://unpkg.com/htmx.org@2.0.4", defer=True),
        ],
        body[main(class_="container")[h1["Records"], content]],
    ]


def record_row(record):
    return tr(id=f"row-{record['id']}")[
        td[str(record["id"])],
        td[record["title"]],
        td[record["status"]],
        td[
            button(
                type="button",
                **{
                    "hx-get": f"/records/{record['id']}/edit",
                    "hx-target": f"#row-{record['id']}",
                    "hx-swap": "outerHTML",
                },
            )["Edit"],
        ],
    ]


def edit_row(record):
    return tr(id=f"row-{record['id']}")[
        td[str(record["id"])],
        td(colspan="3")[
            form(
                **{
                    "hx-post": f"/records/{record['id']}",
                    "hx-target": f"#row-{record['id']}",
                    "hx-swap": "outerHTML",
                },
            )[
                input(
                    type="text",
                    name="title",
                    value=record["title"],
                    **{"aria-label": "Title"},
                ),
                select(name="status", **{"aria-label": "Status"})[
                    option(
                        value="open",
                        selected=record["status"] == "open",
                    )["open"],
                    option(
                        value="done",
                        selected=record["status"] == "done",
                    )["done"],
                ],
                button(type="submit")["Save"],
                button(
                    type="button",
                    **{
                        "hx-get": f"/records/{record['id']}/row",
                        "hx-target": f"#row-{record['id']}",
                        "hx-swap": "outerHTML",
                    },
                )["Cancel"],
            ],
        ],
    ]


def dashboard(records):
    return layout(
        table(class_="striped")[
            thead[tr[th["Id"], th["Title"], th["Status"], th[""]]],
            tbody[[record_row(record) for record in records]],
        ],
    )
```

`app/main.py`:

```python
from fastapi import FastAPI, Form
from fastapi.responses import HTMLResponse

from app import database, pages

app = FastAPI()


@app.get("/", response_class=HTMLResponse)
def dashboard():
    return str(pages.dashboard(database.list_records()))


@app.get("/records/{record_id}/edit", response_class=HTMLResponse)
def edit(record_id: int):
    return str(pages.edit_row(database.get_record(record_id)))


@app.get("/records/{record_id}/row", response_class=HTMLResponse)
def cancel(record_id: int):
    return str(pages.record_row(database.get_record(record_id)))


@app.post("/records/{record_id}", response_class=HTMLResponse)
def save(record_id: int, title: str = Form(...), status: str = Form(...)):
    records = database.list_records()
    record = next(row for row in records if row["id"] == record_id)
    position = records.index(record)
    database.update_record(position, title, status)
    return str(pages.record_row(database.get_record(record_id)))
```

`seed.py`:

```python
import sqlite3

connection = sqlite3.connect("database/dashboard.db")
connection.executescript("""
DROP TABLE IF EXISTS records;
CREATE TABLE records (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    title TEXT NOT NULL,
    status TEXT NOT NULL
);
INSERT INTO records (title, status) VALUES
    ('Write quarterly report', 'open'),
    ('Renew domain name', 'done'),
    ('Review pull request 41', 'open'),
    ('Book team lunch', 'open');
""")
connection.commit()
connection.close()
```

The only test covers the list view:

```python
def test_dashboard_lists_records(client):
    response = client.get("/")
    assert response.status_code == 200
    assert "Write quarterly report" in response.text
```

Nothing posts an edit and checks which row changed.

**Reproduce.** Run `python seed.py`, start `python -m uvicorn app.main:app --port 8000` and open `/`. Click **Edit** on row 2, **Renew domain name**, change the title to `Renew domain name (done)` and save.

Expected: row 2 changes and row 1 is untouched. Actual: row 2 snaps back to its old title, and row 1 now shows `Renew domain name (done)`. Reload and the wrong write persists. In Network, the request is `POST /records/2` with the right form fields and a 200 response, so the browser sent the correct id.

**Trace.** Follow the request through the code:

- `hx-post="/records/2"` reaches `save(record_id=2, title=..., status=...)`.
- `list_records()` returns rows with ids 1 to 4.
- `record` is the row whose id is 2.
- `records.index(record)` is **1** — its position in the list, not its id.
- `update_record(1, title, status)` runs `UPDATE records SET ... WHERE id = ?` with `1`.

So the SQL is correct, the route received the correct id, and the value passed between them is wrong. Confirm with SQLite:

```bash
sqlite3 database/dashboard.db "SELECT id, title, status FROM records ORDER BY id;"
```

Expected under the bug: id 1 has the edited title; id 2 still has `Renew domain name`. Editing the first row is worse than wrong: its position is 0, which matches no record, so the update silently changes nothing.

**Fix.** Pass the route's id and remove the detour through the list:

```python
@app.post("/records/{record_id}", response_class=HTMLResponse)
def save(record_id: int, title: str = Form(...), status: str = Form(...)):
    database.update_record(record_id, title, status)
    return str(pages.record_row(database.get_record(record_id)))
```

Do not change `update_record` to accept a position. Its `WHERE id = ?` is correct; ids identify rows, and positions change whenever the order or filter changes. Rerun the reproduction. Expected: only row 2 changes, and the response shows the new title.
</details>

<details>
<summary>
Show how to verify and document the repair: run the full test suite, add a regression test, update the documentation and write a short change note.
</summary>

---

**1. Run the suite before touching the test.** From the project root:

```bash
pytest -q
```

Expected: every existing test passes, for example `6 passed`. The bug lives in a path the suite never visits, so a green baseline is normal. If something fails, fix the environment or note the pre-existing failure before adding your own test.

**2. Add the regression test.** In `tests/test_dashboard.py`:

```python
def test_editing_a_record_updates_only_that_record(client, temp_db):
    temp_db.execute("DELETE FROM records")
    temp_db.executemany(
        "INSERT INTO records (id, title, status) VALUES (?, ?, ?)",
        [
            (1, "First record", "open"),
            (2, "Second record", "open"),
        ],
    )
    temp_db.commit()

    response = client.post(
        "/records/2",
        data={"title": "Second record (edited)", "status": "done"},
    )
    assert response.status_code == 200

    rows = {
        row["id"]: row
        for row in temp_db.execute(
            "SELECT id, title, status FROM records ORDER BY id"
        )
    }
    assert rows[2]["title"] == "Second record (edited)"
    assert rows[2]["status"] == "done"
    assert rows[1]["title"] == "First record"
```

The test creates its own rows and asserts both halves of the rule: the requested record changed, and the neighbouring record did not. The second assertion is what makes it a regression test for this bug; checking only row 2 could pass while another row changed too. If the `temp_db` fixture creates only the users table, add the `records` schema to it or in this test.

**3. Prove that the test catches the bug.** Temporarily put the two faulty lines back in `save` and run only the new test:

```bash
pytest tests/test_dashboard.py::test_editing_a_record_updates_only_that_record -q
```

Expected failure:

```text
>       assert rows[2]["title"] == "Second record (edited)"
E       AssertionError: assert 'Second record' == 'Second record (edited)'
```

If the test passes with the bug restored, it is not exercising the path: check the URL, the form field names and that `client` uses the same `temp_db` file.

**4. Restore the fix and run everything.** Expected: the new test passes, then `pytest -q` reports all tests, for example `7 passed`. Record the exact command and count where the project's docs ask for it.

**5. Verify in a browser.** With the server running against the seeded database, add a Playwright test:

```python
from playwright.sync_api import expect

BASE_URL = "http://127.0.0.1:8000"


def test_editing_second_row_changes_only_that_row(page):
    page.goto(BASE_URL + "/")
    row = page.locator("#row-2")
    row.get_by_role("button", name="Edit").click()
    row.get_by_label("Title").fill("Second record (edited)")
    row.get_by_label("Status").select_option("done")
    row.get_by_role("button", name="Save").click()

    expect(page.locator("#row-2")).to_contain_text("Second record (edited)")
    expect(page.locator("#row-1")).to_contain_text("First record")
```

Run it with `pytest tests/test_browser.py -q`. Expected: it passes. If it times out, confirm the server is running, the port matches `BASE_URL`, and the database was seeded with ids 1 and 2.

**6. Update the documentation.** Add the behaviour to the project README so the next person does not have to read the route to learn it:

```markdown
### Editing records

Click **Edit** on a row, change the title or status and click **Save**. The row updates in place and other rows are unchanged. **Cancel** discards the change.

The save route passes the record's database id to `update_record`, so the id in the URL selects the row that changes.
```

Also record the test command in the setup section if it is missing.

**7. Write the change note.** In `CHANGELOG.md`:

```markdown
## 2026-12-07

- Fixed record editing: the save route used the record's position in the
  list instead of its database id, so saving one row changed another. It
  now passes the route's record id to `update_record`.
- Added a regression test that edits record 2 and asserts record 1 is
  unchanged.
- Documented the editing behaviour and the test command.
```

Say what a user saw, what caused it, what changed and what now prevents a repeat.

**Common verification failures:**

- **The new test passes with the fix reverted** means it posts to the wrong URL, uses the wrong field names, or reads a different database. Print `response.text` and query `temp_db` directly.
- **The test errors on `no such table: records`** means the fixture did not create the schema; add it where the temporary database is built.
- **The browser test cannot find `#row-2`** means the seed data differs or the page failed; check the server terminal and the page source.
- **The whole suite passes but the browser flow is still wrong** means the tests cover the database or HTTP layer but not the swap; keep the browser test.
- **The docs describe the old behaviour** means they were not updated with the fix; change them in the same commit.

Success: the regression test fails on the old code and passes on the new, the full suite and the browser test are green, and the README and change note describe the repaired behaviour accurately.
</details>

### Section 103: Final review and documentation

<details>
<summary>
Review the complete application architecture.
Explain how every technology contributes to the final application.
Identify the most important things I should understand to maintain the application independently.
</summary>

---

The application has five layers, and one request passes through all of them.

```text
Browser: HTML, CSS, HTMX, Alpine.js
   |  HTTP request
Uvicorn -> FastAPI -> route -> validation/permissions
                              -> app/database.py (sqlite3, PyPika) -> SQLite file
                              -> app/pages.py + app/components.py (htpy)
   |  HTTP response
Browser renders the result
```

**What each technology contributes.**

- **Python** is the language of every server-side file.
- **FastAPI** matches a method and path to a route function, parses forms, runs dependencies and builds responses.
- **Uvicorn** is the server process that listens on a port and hands requests to FastAPI.
- **SQLite** stores the durable data in one file, with transactions and constraints.
- **sqlite3** executes parameterized SQL from Python; **PyPika** builds query structure without gluing values into SQL.
- **htpy** turns Python functions into escaped HTML, so pages and fragments are ordinary testable code.
- **Chota** provides the visual style; **HTMX** swaps server-rendered fragments into the page; **Alpine.js** handles local interactions that never need the server.
- **Argon2** hashes passwords; **Starlette's `SessionMiddleware`** carries a signed identity between requests; a session token plus a hidden field protects state-changing forms from CSRF.
- **pytest** proves the data and route layers; **Playwright** proves what only a browser can show.
- **The hosting platform** supplies Python, HTTPS, environment variables, a persistent disk and restarts.

**The most important things to understand independently:**

1. **Where code runs.** Server code can be trusted; browser code cannot enforce a rule.
2. **The boundaries.** Routes handle HTTP; database functions own SQL; page functions own markup. Keep changes on the correct side.
3. **The request path**, including sessions, permissions and CSRF, so a 401, 403 or 500 points somewhere specific.
4. **The data model and migrations.** A schema change needs an explicit migration and a backup.
5. **The levels of testing** and what each one proves.
6. **Configuration and persistence.** Secrets come from the environment; `database/app.db` lives on a persistent disk; backups are tested.
7. **How to read a traceback and a log**, and how to reproduce a bug before fixing it.

With those, you can change the application deliberately rather than by guessing.
</details>

<details>
<summary>
Create comprehensive project documentation.
Include application purpose, technology choices, installation instructions, project structure, database structure, how to run the application, how to add functionality, how to test it, how to deploy it and how to back it up.
Write for a beginner.
</summary>

---

Add the following sections to the project's `README.md`. Complete the bracketed details, then read the whole document aloud as if you had never seen the project.

**Purpose.** One paragraph: what the application does, who uses it, and what a visitor can accomplish. Example: "Webonomicon is a small member directory. Visitors register and log in; signed-in users can view and manage records; administrators can delete them."

**Features.** A bullet list of what works: registration, login and logout, session-based access control, administrator role, list/search/pagination, create/edit/delete, HTMX updates, Alpine.js dropdowns, automated tests, deployment configuration.

**Technology choices.** Include this table, and say that Docker and a separate database server were deliberately not used:

| Tool | Why it is here |
|---|---|
| Python | readable language for all server-side code |
| FastAPI | routing, forms, dependencies and responses |
| Uvicorn | the server process that runs FastAPI |
| SQLite | durable single-file storage without a database server |
| sqlite3 | executes parameterized SQL from Python |
| PyPika | builds query structure without a full ORM |
| htpy | escaped HTML from ordinary Python functions |
| Chota | small CSS framework for layout and components |
| HTMX | updates parts of the page from server-rendered fragments |
| Alpine.js | local dropdowns, dialogs and tabs without requests |
| argon2-cffi | slow, salted password hashing |
| Starlette `SessionMiddleware` | signed session cookie |
| pytest | automated unit, database and HTTP tests |
| Playwright | browser tests for JavaScript behaviour |
| Render | hosting with HTTPS, environment variables and a persistent disk |

**Requirements and installation.** For a beginner, give every command:

```bash
git clone <repository-url>
cd webonomicon
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
python -m pip install -r requirements.txt
```

Explain that a **virtual environment** is a private folder of packages, and that the activation command must be repeated in each new terminal.

**Configuration.** Include this table, and explain that **environment variables** are settings supplied outside the code. A `.env` file is only a local convenience; the production values live in the provider's dashboard.

| Variable | Local value | Production value | Purpose |
|---|---|---|---|
| `APP_ENV` | `development` | `production` | selects safe defaults |
| `SECRET_KEY` | any development value | 64 random hex characters | signs the session cookie |
| `DATABASE_PATH` | `database/app.db` | `/var/data/app.db` | location of the SQLite file |
| `COOKIE_SECURE` | `0` | `1` | sends the session cookie only over HTTPS |

Include a local `.env.example` with placeholders, never real secrets, and state that `.env` is ignored by Git. Explain how to generate a key:

```bash
python -c "import secrets; print(secrets.token_hex(32))"
```

**Project structure.** Show the tree and one sentence per entry:

```text
app/
  main.py          application object, middleware, routers, error handling
  config.py        environment settings
  database.py      connections, hashing, user CRUD
  queries.py       PyPika query construction
  security.py      CSRF token creation and checking
  components.py    reusable htpy markup
  pages.py         full pages and fragments
  routes/          auth.py, users.py, dashboard.py
  static/          CSS, JavaScript, images
database/app.db    the SQLite database
tests/             pytest and Playwright tests
scripts/backup.py  scheduled SQLite backup job
requirements.txt   pinned dependencies
```

**Database structure.** Show the schema:

```sql
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    email TEXT NOT NULL UNIQUE,
    password_hash TEXT,
    is_admin INTEGER NOT NULL DEFAULT 0,
    created TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP
);
```

Explain each column in plain words, especially `UNIQUE` on email and why `password_hash` is never the password. Note that an existing database from earlier lessons may have a nullable hash for old rows; new rows always have one.

**Running locally.**

```bash
uvicorn app.main:app --reload
```

Open `http://127.0.0.1:8000`. Expected: the homepage, then register, log in and reach the dashboard. State that `--reload` is for development only.

**Adding functionality.** Give a numbered workflow with a small example: decide the behaviour and success criterion; back up the database; write a migration; add a database function with `?` parameters; add a page or component in htpy; add a route that validates input, checks permissions and calls the function; add a test; run the suite; try it in the browser. Warn against putting SQL in routes or HTML strings in database functions.

**Testing.** Explain the levels and commands:

```bash
pytest -q
```

Expected: all unit and database tests pass. Install the browser once with `python -m playwright install chromium`. For browser tests, start the server in a separate terminal, then:

```bash
pytest tests/test_browser.py -q
```

Explain that HTTP tests do not run JavaScript and browser tests do; together they cover the application.

**Deployment.** State the platform, build command, start command, persistent disk mount, configuration variables and health path. Include the exact start command:

```bash
uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

Explain why `0.0.0.0` and `$PORT` are required, and that HTTPS is mandatory for a `Secure` session cookie.

**Backups and restore.** Document the database path, the daily schedule, retention, and where off-site copies live. Use the script from Section 101:

```bash
python scripts/backup.py
```

The restore steps are: stop the service; verify the chosen file with `PRAGMA integrity_check;`; copy it to `DATABASE_PATH`; remove stale `app.db-wal` and `app.db-shm` files; start the service; and check `/health`, a login and a known record. State that a restore must be rehearsed on a copy before it is needed for real.

**Troubleshooting.** Include a table of symptom, likely cause and first check:

| Symptom | Likely cause | First check |
|---|---|---|
| `ModuleNotFoundError: app` | wrong folder or inactive virtual environment | run from the project root with the environment active |
| `no such table: users` | schema not created or wrong database | print `DATABASE_PATH` and run the schema |
| `database is locked` | competing writer or busy timeout too short | one worker, WAL mode, `busy_timeout` |
| 502 after deployment | app not bound to `0.0.0.0:$PORT` or crashed at startup | start command and deploy log |
| login does not persist | `Secure` cookie sent over HTTP, or no session key | DevTools Cookies and `COOKIE_SECURE` |
| 500 response | unhandled exception | traceback in the server log |
| static files 404 | wrong mount or relative URL | `/static/...` path and mount directory |

**Security.** List the controls: Argon2id hashing, generic login errors, signed session cookies with `HttpOnly`, `Secure` and `SameSite=Lax`, CSRF tokens on every POST, backend permission checks, parameterized SQL, escaped HTML, secrets outside the repository, and tested backups. State that hiding a button is not a security control.

Finish with a "Known limitations" and a "Getting help" section. A beginner should be able to install, run, test and deploy from this document alone.
</details>

<details>
<summary>
Perform a final acceptance review.
Verify that the application starts correctly, users can register and log in, records can be created, viewed, edited and deleted, search and pagination work, HTMX interactions work, Alpine.js interactions work, SQLite data persists, security protections are in place, automated tests pass and documentation is complete.
Produce a final report showing completed features, known limitations and recommended future improvements.
</summary>

---

Run the acceptance review against a fresh environment: a new virtual environment, a new empty database and production-like settings.

**1. Startup.** `python -m pip install -r requirements.txt`, then `uvicorn app.main:app`. Expected: the startup log names the mode and database path, `GET /` returns 200 and `GET /health` returns `{"status":"ok"}`. No traceback, no secret in the log.

**2. Registration and login.** Register a new account. Expected: 303 to login, a friendly success message, one row with an `$argon2id$` hash. Try a duplicate email, a short password and mismatched passwords; expected: clear messages and no extra row. Log in; expected: dashboard with the person's name and a session cookie with `HttpOnly`, `SameSite=Lax`, and `Secure` in production. Log out; expected: `/dashboard` redirects to login again.

**3. Records.** Create, view, edit and delete a record. Expected: each change appears after the response, the database matches the page, and `created` is preserved. As an ordinary user, attempt deletion; expected 403. As an administrator, deletion succeeds. Try the same delete by direct request; expected: the backend, not the hidden button, decides.

**4. Search and pagination.** Search for a known term. Expected: only matching rows, an empty-state message for no matches, and the count consistent with the database. Move to the next page and back. Expected: the correct rows, no duplicates across pages, and a stable order.

**5. HTMX.** In DevTools → Network, clear the log and use a form, search, edit and delete. Expected: one request per action, fragments rather than full documents, the target updated, no page navigation and no console errors. A full page reload means HTMX did not intercept the form.

**6. Alpine.js.** Open and close the dropdown, modal, tabs and help panel. Expected: local changes with no network request, correct ARIA state and a clean console. A request means server data was placed in an Alpine interaction.

**7. SQLite persistence.** Create a marker record, restart the server and reload. Expected: the record still exists with the same id. On a host, redeploy as well. A loss means an ephemeral filesystem or the wrong `DATABASE_PATH`.

**8. Security.** Perform the Section 94 checklist. Expected: an injection string does not alter SQL, a script tag renders as text, a missing or altered CSRF token returns 403, private URLs are refused when signed out, an ordinary user gets 403 on admin actions, and no password or secret appears in the database, page source or logs.

**9. Tests.** `pytest -q` with the server stopped. Expected: every unit and database test passes, with no skips. Start the server, then `pytest tests/test_browser.py -q`. Expected: every browser test passes. Re-run the unit suite; expected: the real database unchanged.

**10. Documentation.** A person who has never seen the project follows the README from clone to running app. Expected: every command works, the schema matches, and the deployment and restore sections name real paths and values.

**Final report.** Fill this in and put it in the repository:

```text
Webonomicon final acceptance report
Date:
Version or commit:
Environment:
Reviewer:

Completed features
- Registration, login, logout; session and role enforcement
- Record create, read, edit, delete; search and pagination
- HTMX fragments; Alpine.js interactions
- Security controls: Argon2id, CSRF, parameterized SQL, escaping, cookie flags
- Tests: unit, database, HTTP and browser suites passing
- Deployment: persistent disk, HTTPS, configuration, health check
- Documentation: installation, structure, schema, testing, deployment, backups

Known limitations
- SQLite allows one writer and one application instance without shared storage
- No email verification, password reset, rate limiting or account lockout
- A single administrator role; no audit log
- Backups are copied off-site manually
- Session data is a signed cookie, so it is readable by the client and size-limited

Recommended future improvements, in priority order
1. Rate limiting and login throttling
2. Email verification and password reset
3. Automated off-site backups with restore drills
4. Audit logging for administrative actions
5. Security headers and a content security policy
6. PostgreSQL if traffic or multiple instances require it
7. Accessibility and mobile review
8. Continuous integration running pytest on every push

Unexpected results and evidence:
Sign-off:
```

Success: every numbered check behaves as stated, the report is complete and dated, and the remaining limitations are deliberate rather than unknown.
</details>

## Part 3: Design notes

### Technologies

- [Python][python] is our programming language.
  It is readable, widely supported and suitable for learning and building web applications.
- [FastAPI][fastapi] receives requests from the browser and executes the Python code that handles application functionality.
  It is lightweight and does not force us to adopt an extensive collection of integrated framework features.
- [SQLite][sqlite] stores information in a local database file.
  We deliberately avoid PostgreSQL because a separate database server introduces installation, configuration and administration responsibilities.
  SQLite is suitable for learning and many small applications. Its write-concurrency and hosting-storage limitations must be considered when deploying.
- [PyPika][pypika] constructs SQL queries.
  Python's built-in sqlite3 library executes them.
  This avoids a full ORM and keeps database operations visible.
  We use parameterized SQL for user-supplied values. Query construction must never be confused with safe parameter binding.
- [htpy][htpy] generates HTML using Python.
  It allows us to organize HTML into reusable Python functions; we use it instead of Jinja2 or other templating engines.
  [HTMX][htmx] allows the browser to request information from the server and update portions of a webpage.
  It avoids the need for a separate frontend application.
- [Alpine.js][alpine] handles small browser interactions such as dropdowns, dialogs and tabs.
  It complements HTMX rather than replacing it.
- [Chota][chota] provides basic CSS styling and layout utilities without requiring the complexity of a large utility-first framework.
- [pytest][pytest] allows us to automatically check that our application behaves correctly.
- [Playwright][playwright] controls a real browser from Python.
  It lets us test the parts of an application that only work in a browser: HTMX updates, Alpine.js interactions and JavaScript errors.
  Its automatic waiting makes browser tests more reliable than tests that pause for a fixed number of seconds.

### The final project structure

The final layout of the project is shown below.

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

### The AI tutor's permanent instructions

Use these instructions alongside every one of the 309 prompts.

#### Teaching behaviour

- Teach before implementing.
- Introduce terminology before using it.
- Explain concepts in ordinary language.
- Use analogies and small examples.
- Never assume previous professional development experience.
- Never introduce a future technology prematurely.

#### Development behaviour

- Work with the existing project.
- Preserve working code.
- Make small, understandable changes.
- Explain each new file.
- Explain each new dependency.
- Avoid unnecessary abstraction.
- Avoid introducing additional frameworks.
- Never change the agreed technology stack without asking.

#### Testing behaviour

- Every feature must have a clear success criterion.
- Explain how to run the test.
- Explain the expected result.
- Diagnose failures before proceeding.
- Use automated tests where appropriate.
- Test at the level closest to the problem: unit tests for logic, HTTP tests for routes and browser tests for behaviour that requires JavaScript.
- Do not claim something works without verifying it.

#### Progress tracking

At the end of every completed section, maintain a short progress record containing:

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
