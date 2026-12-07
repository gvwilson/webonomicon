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

<details>
<summary>1A. What is the next concept I need to understand?</summary>

**Prompt:**

- I want to build a web application with your assistance, but I am a beginner.
- Explain what a web application is.
- Introduce the difference between a website and a web application. Explain what a web browser, web server, user and application are.
- Use an everyday example of an application that allows people to register, log in and manage information.
- Explain every technical term in plain English. Do not write code yet.

**Example answer:**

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
<summary>1B. What is the next thing I should build?</summary>

**Prompt:**

- Help me sketch the basic structure of the application we intend to build.
- Describe its main screens and what users will be able to do.
- Do not write code. Create a simple written description of the application, including a homepage, login page, dashboard and records page.

**Example answer:**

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
<summary>1C. How do I tell it's working?</summary>

**Prompt:**

- Review the application description.
- Give me a checklist to verify that I understand the difference between a website and a web application and can describe the purpose of each proposed screen.
- Ask me a few beginner-friendly questions and correct any misunderstandings.

**Example answer:**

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

#### Section 2: How the internet works

<details>
<summary>2A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how information travels between a web browser and a web server.
- Introduce URLs, HTTP, requests and responses.
- Explain each term using an analogy.
- Show a simple diagram of a browser requesting a webpage and receiving it from a server.
- Do not introduce FastAPI or any programming framework yet.

**Example answer:**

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
<summary>2B. What is the next thing I should build?</summary>

**Prompt:**

- Help me create a simple diagram showing how someone opens our application in a browser.
- Show the browser, internet connection, server and returned webpage.
- Explain what each part does.

**Example answer:**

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
<summary>2C. How do I tell it's working?</summary>

**Prompt:**

- Explain how I can observe requests and responses when visiting an ordinary website.
- Show me how to use the browser's developer tools to inspect a webpage request and its response status.

**Example answer:**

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

#### Section 3: Introduction to HTML

<details>
<summary>3A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce HTML (HyperText Markup Language).
- Explain that HTML describes the structure and content of webpages.
- Explain elements, tags, attributes and nesting using simple examples.
- Introduce headings, paragraphs, links, buttons and forms.
- Do not assume I know HTML terminology.

**Example answer:**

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
<summary>3B. What is the next thing I should build?</summary>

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
<summary>3C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to open the HTML file in my browser.
- Explain what I should see and how to diagnose problems if the page does not display correctly.

**Example answer:**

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

#### Section 4: Introduction to CSS

<details>
<summary>4A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce CSS (Cascading Style Sheets).
- Explain that CSS controls the appearance of HTML.
- Introduce selectors, properties and values.
- Explain colours, fonts, backgrounds, borders and spacing.
- Use examples that build on our existing HTML page.

**Example answer:**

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
<summary>4B. What is the next thing I should build?</summary>

**Prompt:**

- Add a CSS file called style.css to our project.
- Use it to change the colours, fonts, spacing and appearance of the existing HTML page.
- Explain how the HTML file connects to the CSS file.

**Example answer:**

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
<summary>4C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to verify that the CSS file is loading.
- Explain how to use the browser's developer tools to inspect an element and identify styling problems.

**Example answer:**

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

#### Section 5: Responsive web design

<details>
<summary>5A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain responsive web design.
- Explain why a webpage must adapt to different screen sizes.
- Introduce viewport settings, flexible widths and CSS media queries.
- Use examples suitable for a beginner.

**Example answer:**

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
<summary>5B. What is the next thing I should build?</summary>

**Prompt:**

- Modify our existing webpage so that it works on desktop and mobile.
- Use a flexible layout and a simple CSS media query.
- Explain every change.

**Example answer:**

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
<summary>5C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to test the page at different screen widths using browser developer tools.
- Explain what successful responsive behaviour looks like.

**Example answer:**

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

#### Section 6: Introduction to JavaScript

<details>
<summary>6A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce JavaScript.
- Explain how it allows webpages to respond to user actions.
- Introduce events, functions, variables and simple browser interactions.
- Explain how JavaScript differs from HTML and CSS.

**Example answer:**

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
<summary>6B. What is the next thing I should build?</summary>

**Prompt:**

- Add a small JavaScript file to our existing webpage.
- Create a button that displays a message when clicked.
- Create another interaction that shows and hides a paragraph.
- Explain every line.

**Example answer:**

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
<summary>6C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to test both JavaScript interactions.
- Explain how to identify JavaScript errors in the browser console.

**Example answer:**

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

#### Section 7: Understanding frontend and backend

<details>
<summary>7A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain frontend and backend development.
- Introduce the browser as the place where the frontend runs and the server as the place where backend code runs.
- Explain what each part is responsible for.

**Example answer:**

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
<summary>7B. What is the next thing I should build?</summary>

**Prompt:**

- Create a diagram illustrating the frontend and backend of our planned application.
- Show where HTML, CSS and JavaScript run, and where Python and the database will eventually run.
- Do not implement the backend yet.

**Example answer:**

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
<summary>7C. How do I tell it's working?</summary>

**Prompt:**

- Ask me to describe the responsibilities of the frontend and backend using our login example.
- Correct any misunderstandings.

**Example answer:**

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

#### Section 8: Introduction to databases

<details>
<summary>8A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a database is and why applications need one.
- Introduce tables, rows, columns, records and primary keys.
- Use a user database as an example.
- Do not introduce SQL yet.

**Example answer:**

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
<summary>8B. What is the next thing I should build?</summary>

**Prompt:**

- Design a simple users table on paper.
- Include an ID, name, email address and account creation date.
- Show three example records.
- Explain why each column exists.

**Example answer:**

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
<summary>8C. How do I tell it's working?</summary>

**Prompt:**

Give me a small exercise to check that I understand tables, rows, columns and primary keys.

**Example answer:**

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

#### Section 9: Introduction to Python

<details>
<summary>9A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Python as the programming language we will use for the backend.
- Explain what programming means and introduce variables, strings, numbers, Boolean values and functions.
- Use small examples.

**Example answer:**

**Python** is our programming language. We will use it for the backend: the part that runs on the server later. Python is popular for teaching because it reads close to English and does not require a lot of punctuation.

**Programming** means writing precise instructions for a computer. The computer does exactly what the instructions say, in order, which is why small details matter.

The basic building blocks:

- A **variable** is a named place to keep a value:

```python
name = "Alex"
age = 25
```

- A **string** is text, written in quotes. `"Alex"` is a string.
- A **number** can be an **integer** (a whole number such as 25) or a **floating-point number** (a decimal such as 25.5).
- A **Boolean** is either `True` or `False`. It answers a yes/no question, such as whether an account is active.
- A **function** is a reusable block of instructions with a name:

```python
def greet(person):
    return "Hello, " + person
```

`def` starts the definition; `greet` is the name; `person` is a **parameter**, a value the function receives; `return` sends a result back. We call the function with `greet("Alex")`, and it produces `"Hello, Alex"`.

`print` displays a value in the terminal:

```python
print(greet("Alex"))
```

Think of a function as a recipe: it has a name, it may need ingredients (parameters), it follows steps and it produces a dish (the return value). Variables are the labelled containers on the kitchen counter.

We will use these ideas in a small program next.

</details>

<details>
<summary>9B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple Python program that stores a user's name, age and email address.
- Display those values on the screen.
- Explain every line.

**Example answer:**

Create a file called `user_info.py` and enter this complete program:

```python
name = "Alex"
age = 25
email = "alex@example.com"

print("Name:", name)
print("Age:", age)
print("Email:", email)
```

What each line does:

- `name = "Alex"` creates a variable called `name` and stores the string `"Alex"`. The quotes are part of the syntax; they are not printed.
- `age = 25` stores the integer 25. No quotes, because it is a number rather than text.
- `email = "alex@example.com"` stores the email address as a string.
- `print("Name:", name)` displays two values: the literal text `Name:` and the value of `name`. The comma separates them, and Python adds a single space between them.
- The next two `print` calls do the same for age and email.

Expected output:

```text
Name: Alex
Age: 25
Email: alex@example.com
```

Why use labels? If we printed only the values, the output would be harder to understand. Descriptive labels make the program's result clear to a human reader.

Why not combine everything into one `print`? You could, but one value per line is easier to read and easier to check. We will format text more flexibly later.

Save the file. The name matters only in that you must use the same name when running it. The program has no input and no decisions yet; it simply stores three values and displays them. That is enough to practise variables and `print`.

</details>

<details>
<summary>9C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to run the program and verify its output.
- Explain how to recognize common errors such as misspelled variable names.

**Example answer:**

Open a terminal in the folder containing `user_info.py` and run:

```bash
python user_info.py
```

On some systems you may need `python3` instead of `python`. The terminal should display:

```text
Name: Alex
Age: 25
Email: alex@example.com
```

If you see that, the program ran correctly.

Common errors and how to read them:

- **`NameError: name 'nmae' is not defined`.** A variable name is misspelled. Python reports the name it did not recognize and the line number. Variable names are case-sensitive: `Name` and `name` are different.
- **`SyntaxError: unterminated string literal`.** A quotation mark is missing. Check that every opening quote has a closing quote.
- **`SyntaxError: invalid syntax`.** Often a missing parenthesis or an extra symbol. Look at the line above the reported one too.
- **`IndentationError`.** Python uses indentation to group code. At the top level, lines should start at the left margin.
- **`python: can't open file 'user_info.py'`.** The terminal is in a different folder, or the filename is wrong. Use `pwd` (macOS/Linux) or `cd` (Windows) to check location, and `ls` or `dir` to list files.

Read tracebacks from the bottom up: the last line names the error, and the lines above show where it happened. Fix one error, run again, and repeat. When the output matches the expected three lines, this step is complete.

</details>

#### Section 10: Putting the concepts together

<details>
<summary>10A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review everything learned so far.
- Explain how a browser, HTML, CSS, JavaScript, Python, a server and a database eventually work together.
- Use the example of someone registering for an application.
- Do not introduce any new technology.

**Example answer:**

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
<summary>10B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple written blueprint for our application.
- Describe the pages, information and actions it will support.
- Keep the initial scope small.

**Example answer:**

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
<summary>10C. How do I tell it's working?</summary>

**Prompt:**

- Review the blueprint and create a list of requirements that can be tested later.
- Explain how we will know when each feature is complete.

**Example answer:**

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

### Phase 2: Preparing the development environment

**Objective:** Install and understand the tools required to build the application.

#### Section 11: Understanding the terminal

<details>
<summary>11A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a terminal is.
- Introduce commands, directories, file paths and the current working directory.
- Explain why developers use terminals.

**Example answer:**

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
<summary>11B. What is the next thing I should build?</summary>

**Prompt:**

- Guide me through creating a project folder using the terminal.
- Show how to enter the folder, list its contents and create another folder inside it.
- Provide operating-system-specific instructions.

**Example answer:**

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
<summary>11C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to verify that the project folder and notes folder exist.
- Explain what to do if a command is not recognized.

**Example answer:**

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

#### Section 12: Installing Python

<details>
<summary>12A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how Python is installed and how the computer executes Python programs.
- Explain the difference between Python source code and the Python interpreter.

**Example answer:**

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
<summary>12B. What is the next thing I should build?</summary>

**Prompt:**

- Guide me through installing Python on my operating system.
- Show me how to create a file called hello.py containing a simple message.

**Example answer:**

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
<summary>12C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to run the Python program from the terminal.
- Explain how to verify the Python version.

**Example answer:**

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

#### Section 13: Installing a code editor

<details>
<summary>13A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a code editor is and why developers use one.
- Introduce Visual Studio Code as our chosen editor.
- Explain the difference between editing code and executing code.

**Example answer:**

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
<summary>13B. What is the next thing I should build?</summary>

**Prompt:**

- Guide me through installing Visual Studio Code.
- Open our project folder, create a Python file and enter a simple program.

**Example answer:**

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
<summary>13C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to save the file and run it from the terminal.
- Explain how to confirm that the correct project folder is open.

**Example answer:**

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

#### Section 14: Understanding Python packages

<details>
<summary>14A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a Python package is.
- Introduce reusable libraries and explain why programmers install packages instead of writing every feature themselves.
- Introduce pip as Python's package installer.

**Example answer:**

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
<summary>14B. What is the next thing I should build?</summary>

**Prompt:**

- Demonstrate installing a small, harmless Python package in our project environment.
- Show how to check that it is installed.

**Example answer:**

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
<summary>14C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to inspect the installed package and import it from Python.
- Explain how to diagnose an installation failure.

**Example answer:**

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

#### Section 15: Understanding virtual environments

<details>
<summary>15A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a Python virtual environment is.
- Explain why different projects may need different package versions.
- Use a simple analogy.

**Example answer:**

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
<summary>15B. What is the next thing I should build?</summary>

**Prompt:**

- Create a virtual environment for our application.
- Show how to activate and deactivate it on my operating system.
- Explain how package installation works inside it.

**Example answer:**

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
<summary>15C. How do I tell it's working?</summary>

**Prompt:**

Show me how to confirm that the virtual environment is active and that Python packages are being installed into it.

**Example answer:**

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

#### Section 16: Organizing project files

<details>
<summary>16A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain why applications use folders and separate files.
- Introduce Python files, HTML files, CSS files, JavaScript files and configuration files.
- Explain what each is for.

</details>

<details>
<summary>16B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple project folder structure.
- Include only the files and folders that we currently need.
- Explain the purpose of each one.

</details>

<details>
<summary>16C. How do I tell it's working?</summary>

**Prompt:**

- Check the project structure and verify that each file is in the correct location.
- Explain how to open and edit each file in Visual Studio Code.

</details>

#### Section 17: Understanding application configuration

<details>
<summary>17A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain application configuration and environment variables.
- Introduce the idea that settings such as application mode, database location and secret keys should be configurable without changing source code.
- Explain why secrets must be protected.

</details>

<details>
<summary>17B. What is the next thing I should build?</summary>

**Prompt:**

- Create an example .env.example file and a simple configuration approach.
- Explain which values belong in configuration and which belong in application code.
- Do not introduce a configuration framework unnecessarily.

</details>

<details>
<summary>17C. How do I tell it's working?</summary>

**Prompt:**

- Demonstrate changing a harmless application setting and verifying that the application reads the new value.
- Explain how to ensure real secret files are excluded from version control.

</details>

#### Section 18: Verify the development environment

<details>
<summary>18A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how all our development tools fit together.
- Review Python, the virtual environment, Visual Studio Code and the terminal.

</details>

<details>
<summary>18B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple Python program in our project.
- Save it and document how to run it.

</details>

<details>
<summary>18C. How do I tell it's working?</summary>

**Prompt:**

- Perform a complete environment check.
- Verify that Python runs, the virtual environment activates and the editor opens the project.
- Produce a checklist of successful results.

</details>

### Phase 3: Learning Python through practical examples

**Objective:** Become comfortable with the Python concepts needed to understand our application.

#### Section 19: Python data types

<details>
<summary>19A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain Python data types.
- Introduce strings, integers, floating-point numbers and Boolean values.
- Explain why different kinds of information have different types.

</details>

<details>
<summary>19B. What is the next thing I should build?</summary>

**Prompt:**

- Create a Python program that stores a person's name, age, email address and account status.
- Display each value with a descriptive label.

</details>

<details>
<summary>19C. How do I tell it's working?</summary>

**Prompt:**

- Run the program and verify that each value displays correctly.
- Demonstrate what happens when a number is accidentally treated as text.

</details>

#### Section 20: Python decisions

<details>
<summary>20A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain conditional statements using if, elif and else.
- Show how a program chooses between different actions.

</details>

<details>
<summary>20B. What is the next thing I should build?</summary>

**Prompt:**

- Create a program that checks whether a user is old enough to access a fictional service.
- Use simple conditions and explain the code.

</details>

<details>
<summary>20C. How do I tell it's working?</summary>

**Prompt:**

- Test the program with values above, below and equal to the required age.
- Explain the expected output.

</details>

#### Section 21: Python loops

<details>
<summary>21A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what loops are.
- Introduce for and while loops.
- Use an everyday example of repeating a task.

</details>

<details>
<summary>21B. What is the next thing I should build?</summary>

**Prompt:**

- Create a program that displays a list of five users using a loop.
- Explain how the loop processes each user.

</details>

<details>
<summary>21C. How do I tell it's working?</summary>

**Prompt:**

- Run the program and verify that every user is displayed once.
- Explain what could cause an infinite loop.

</details>

#### Section 22: Python functions

<details>
<summary>22A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain functions and why they are useful.
- Introduce function names, arguments, return values and function calls.

</details>

<details>
<summary>22B. What is the next thing I should build?</summary>

**Prompt:**

- Create functions that:
  - Format a person's name.
  - Check whether an email field is empty.
  - Return a greeting.
- Explain each function.

</details>

<details>
<summary>22C. How do I tell it's working?</summary>

**Prompt:**

- Call each function with different values.
- Show me how to recognize a correct return value and a missing return statement.

</details>

#### Section 23: Lists and dictionaries

<details>
<summary>23A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain Python lists and dictionaries.
- Show how lists hold multiple items and dictionaries associate names with values.

</details>

<details>
<summary>23B. What is the next thing I should build?</summary>

**Prompt:**

- Create a list of dictionaries representing five users.
- Demonstrate adding a user, finding a user and updating a user's information.

</details>

<details>
<summary>23C. How do I tell it's working?</summary>

**Prompt:**

Run the program and verify that additions and updates produce the expected results.

</details>

#### Section 24: Python modules

<details>
<summary>24A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain Python modules.
- Explain how functions can be placed in separate files and imported into another file.

</details>

<details>
<summary>24B. What is the next thing I should build?</summary>

**Prompt:**

- Create two Python files.
- Put a few reusable functions in one file and import them into the other.
- Explain the import statement.

</details>

<details>
<summary>24C. How do I tell it's working?</summary>

**Prompt:**

- Run the main file and verify that the imported functions work.
- Explain common import-path errors.

</details>

#### Section 25: Python error handling

<details>
<summary>25A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain Python errors and exceptions.
- Introduce try, except and finally.
- Explain why programs should handle expected errors gracefully.

</details>

<details>
<summary>25B. What is the next thing I should build?</summary>

**Prompt:**

- Create a program that asks for a number and handles invalid input without crashing.
- Explain how the error-handling code works.

</details>

<details>
<summary>25C. How do I tell it's working?</summary>

**Prompt:**

- Test valid input, invalid text and empty input.
- Explain the expected result in each case.

</details>

#### Section 26: Reading and writing files

<details>
<summary>26A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how Python reads and writes files.
- Introduce file paths, opening files, reading contents and saving contents.

</details>

<details>
<summary>26B. What is the next thing I should build?</summary>

**Prompt:**

- Create a program that writes a person's name to a text file and then reads it back.
- Explain the file operations.

</details>

<details>
<summary>26C. How do I tell it's working?</summary>

**Prompt:**

- Run the program and verify that the file is created and contains the expected information.
- Explain what happens if the file cannot be found.

</details>

#### Section 27: Input validation

<details>
<summary>27A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain why programs must validate information supplied by users.
- Introduce required fields, allowed values and basic email validation.

</details>

<details>
<summary>27B. What is the next thing I should build?</summary>

**Prompt:**

- Create a Python function that checks whether a registration record contains a name and a valid-looking email address.
- Explain the limitations of simple email validation.

</details>

<details>
<summary>27C. How do I tell it's working?</summary>

**Prompt:**

- Test valid information, missing information and incorrectly formatted email addresses.
- Show the expected results.

</details>

#### Section 28: Build a command-line application

<details>
<summary>28A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain CRUD operations: Create, Read, Update and Delete.
- Explain why most information-management applications need these four operations.

</details>

<details>
<summary>28B. What is the next thing I should build?</summary>

**Prompt:**

- Build a small command-line application that allows someone to add, view, edit and delete records.
- Use lists, dictionaries, functions and loops.
- Keep the code beginner-friendly.

</details>

<details>
<summary>28C. How do I tell it's working?</summary>

**Prompt:**

- Provide a complete test sequence demonstrating all four operations.
- Explain the expected output after each action.

</details>

### Phase 4: Learning SQLite and database queries

**Objective:** Store and retrieve information using a simple local database.

#### Section 29: Understanding SQL

<details>
<summary>29A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce SQL.
- Explain that it is a language used to communicate with relational databases.
- Introduce SELECT, INSERT, UPDATE and DELETE.

</details>

<details>
<summary>29B. What is the next thing I should build?</summary>

**Prompt:**

- Write a few simple SQL statements using a hypothetical users table.
- Explain each statement without executing it yet.

</details>

<details>
<summary>29C. How do I tell it's working?</summary>

**Prompt:**

- Give me small SQL reading exercises.
- Ask me to identify what each query would do and explain the correct answer.

</details>

#### Section 30: Introduction to SQLite

<details>
<summary>30A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce SQLite.
- Explain that it is a relational database stored in a file.
- Explain why we do not need to install and administer a separate database server.

</details>

<details>
<summary>30B. What is the next thing I should build?</summary>

**Prompt:**

- Create a SQLite database file for our application.
- Use a simple Python example to open the database.
- Explain what the database file represents.

</details>

<details>
<summary>30C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to verify that the database file exists and that Python can open it.
- Explain how to diagnose permission and file-path problems.

</details>

#### Section 31: Database tables

<details>
<summary>31A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain database tables, columns, rows, primary keys and data types.
- Introduce basic SQL table creation.

</details>

<details>
<summary>31B. What is the next thing I should build?</summary>

**Prompt:**

- Create a users table in our SQLite database.
- Include an integer ID, name, email address and creation date.
- Explain every SQL statement.

</details>

<details>
<summary>31C. How do I tell it's working?</summary>

**Prompt:**

Show me how to inspect the database and verify that the users table exists with the correct columns.

</details>

#### Section 32: Adding records

<details>
<summary>32A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how INSERT statements add records to a database.
- Explain the difference between a column and the value inserted into it.

</details>

<details>
<summary>32B. What is the next thing I should build?</summary>

**Prompt:**

- Insert three example users into our SQLite users table.
- Explain the SQL statement and how SQLite generates primary keys.

</details>

<details>
<summary>32C. How do I tell it's working?</summary>

**Prompt:**

Retrieve the inserted records and verify that all three appear correctly.

</details>

#### Section 33: Retrieving records

<details>
<summary>33A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain SQL SELECT statements.
- Introduce WHERE, ORDER BY and LIMIT.
- Use examples involving our users table.

</details>

<details>
<summary>33B. What is the next thing I should build?</summary>

**Prompt:**

Create queries that retrieve all users, retrieve one user by ID and retrieve users in alphabetical order.

</details>

<details>
<summary>33C. How do I tell it's working?</summary>

**Prompt:**

- Run each query and verify that the correct records are returned.
- Explain how to identify incorrect filtering conditions.

</details>

#### Section 34: Updating and deleting records

<details>
<summary>34A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain SQL UPDATE and DELETE.
- Explain why WHERE conditions are important and what can happen if they are omitted.

</details>

<details>
<summary>34B. What is the next thing I should build?</summary>

**Prompt:**

- Update one user's email address and delete another user's record.
- Use explicit WHERE conditions.

</details>

<details>
<summary>34C. How do I tell it's working?</summary>

**Prompt:**

- Retrieve the affected records and verify that the update and deletion occurred correctly.
- Explain how to avoid accidental changes to every record.

</details>

#### Section 35: Python sqlite3

<details>
<summary>35A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Python's built-in sqlite3 library.
- Explain that it allows Python programs to connect to SQLite and execute SQL.
- Introduce connections, cursors and transactions.

</details>

<details>
<summary>35B. What is the next thing I should build?</summary>

**Prompt:**

- Create a Python file that connects to our database, retrieves users and displays them.
- Explain every line.

</details>

<details>
<summary>35C. How do I tell it's working?</summary>

**Prompt:**

- Run the Python program and compare its output with the records stored in SQLite.
- Explain how to diagnose database connection errors.

</details>

#### Section 36: Safe database queries

<details>
<summary>36A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain SQL injection.
- Show why directly combining user-supplied text with SQL statements can be dangerous.
- Introduce parameterized queries.

</details>

<details>
<summary>36B. What is the next thing I should build?</summary>

**Prompt:**

- Modify our database functions to use sqlite3 placeholders and bound parameters for all user-supplied values.
- Explain the difference between SQL code and parameter values.

</details>

<details>
<summary>36C. How do I tell it's working?</summary>

**Prompt:**

- Test ordinary input, input containing apostrophes and unusual characters.
- Verify that the input is treated as data rather than executable SQL.

</details>

#### Section 37: Introduction to PyPika

<details>
<summary>37A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce PyPika as a Python SQL query builder.
- Explain that it constructs SQL statements through Python expressions.
- Explain the difference between writing SQL manually and building it with PyPika.
- Explain what a query builder does and does not do.

</details>

<details>
<summary>37B. What is the next thing I should build?</summary>

**Prompt:**

- Install PyPika.
- Create a small example that constructs a SELECT query for the users table.
- Display the generated SQL.
- Explain each part of the Python expression.

</details>

<details>
<summary>37C. How do I tell it's working?</summary>

**Prompt:**

- Run the example and verify that PyPika generates the expected SQL.
- Compare the generated SQL with the equivalent statement written manually.

</details>

#### Section 38: Combine PyPika and sqlite3

<details>
<summary>38A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how PyPika and sqlite3 work together.
- Explain that PyPika constructs SQL while sqlite3 executes it.
- Explain parameter binding and why generated SQL must not be treated as automatically safe for arbitrary user input.

</details>

<details>
<summary>38B. What is the next thing I should build?</summary>

**Prompt:**

- Create a small database module that uses PyPika to build suitable queries and sqlite3 to execute them.
- Support retrieving users and adding records.
- Use safe parameter binding for user-provided values. If a particular query-builder operation cannot produce a safely parameterized query, use a simple parameterized sqlite3 statement instead.
- Do not introduce an ORM, model classes or repository framework.

</details>

<details>
<summary>38C. How do I tell it's working?</summary>

**Prompt:**

- Test retrieving and inserting records.
- Verify that the generated SQL is correct and that user-supplied values are safely bound.
- Explain the difference between query construction and execution.

</details>

### Phase 5: Learning FastAPI

**Objective:** Turn our Python program into a working web application.

#### Section 39: What is FastAPI?

<details>
<summary>39A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce FastAPI as our Python web framework.
- Explain what a framework does and how FastAPI receives browser requests and returns responses.
- Explain why we are choosing it.

</details>

<details>
<summary>39B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple FastAPI application that returns a welcome message.
- Explain the structure of the application.

</details>

<details>
<summary>39C. How do I tell it's working?</summary>

**Prompt:**

- Show me how to verify that the application can respond to a browser request.
- Explain the expected response.

</details>

#### Section 40: Installing FastAPI

<details>
<summary>40A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how FastAPI is installed as a Python package.
- Explain how it relates to our virtual environment.

</details>

<details>
<summary>40B. What is the next thing I should build?</summary>

**Prompt:**

- Install FastAPI in our virtual environment.
- Create the smallest possible application with one route.
- Explain every line.

</details>

<details>
<summary>40C. How do I tell it's working?</summary>

**Prompt:**

- Verify that FastAPI is installed and that the application imports successfully.
- Explain common installation errors.

</details>

#### Section 41: Running the server

<details>
<summary>41A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Uvicorn.
- Explain that it runs our FastAPI application as a web server.
- Explain the difference between our Python application and the program that serves it over HTTP.

</details>

<details>
<summary>41B. What is the next thing I should build?</summary>

**Prompt:**

- Install Uvicorn and run our application locally.
- Explain the command used to start the server.

</details>

<details>
<summary>41C. How do I tell it's working?</summary>

**Prompt:**

- Open the application in a browser.
- Explain how to recognize successful startup and how to diagnose port conflicts.

</details>

#### Section 42: Application routes

<details>
<summary>42A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a route is in a web application.
- Explain how URLs connect to Python functions.

</details>

<details>
<summary>42B. What is the next thing I should build?</summary>

**Prompt:**

- Create homepage, about and contact routes in FastAPI.
- Return a simple response from each route.

</details>

<details>
<summary>42C. How do I tell it's working?</summary>

**Prompt:**

- Visit each URL and verify that it displays the correct response.
- Test an unknown URL and explain the result.

</details>

#### Section 43: HTTP methods

<details>
<summary>43A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain HTTP GET and POST.
- Explain why retrieving information and submitting information are different operations.

</details>

<details>
<summary>43B. What is the next thing I should build?</summary>

**Prompt:**

- Create one GET route and one POST route.
- Demonstrate sending information to the POST route.

</details>

<details>
<summary>43C. How do I tell it's working?</summary>

**Prompt:**

- Test both routes and explain the expected responses.
- Show how to inspect the request method in browser developer tools.

</details>

#### Section 44: HTML forms and FastAPI

<details>
<summary>44A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how HTML forms send information to a web server.
- Introduce form fields, input names and submitted values.

</details>

<details>
<summary>44B. What is the next thing I should build?</summary>

**Prompt:**

- Create a contact form that submits a name and email address to FastAPI.
- Display the submitted information in the response.

</details>

<details>
<summary>44C. How do I tell it's working?</summary>

**Prompt:**

- Submit different values and verify that FastAPI receives them correctly.
- Explain how to diagnose missing form fields.

</details>

#### Section 45: Understanding Pydantic

<details>
<summary>45A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Pydantic.
- Explain that it checks whether incoming information has the expected structure and data types.
- Explain how FastAPI uses it.

</details>

<details>
<summary>45B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple Pydantic data model for a user with a name and email address.
- Use it to validate a submitted request.

</details>

<details>
<summary>45C. How do I tell it's working?</summary>

**Prompt:**

- Test valid and invalid data.
- Explain the validation response and what information it provides.

</details>

#### Section 46: Connecting FastAPI to SQLite

<details>
<summary>46A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how a web request can cause Python to retrieve information from SQLite.
- Introduce the idea of a database connection used by a route.
- Explain how connections and transactions are managed.

</details>

<details>
<summary>46B. What is the next thing I should build?</summary>

**Prompt:**

- Connect our FastAPI application to the existing SQLite database.
- Create a route that retrieves users and returns their information.
- Use our existing database functions.

</details>

<details>
<summary>46C. How do I tell it's working?</summary>

**Prompt:**

- Open the route in a browser and verify that the database records are returned.
- Explain how to diagnose database path and connection problems.

</details>

#### Section 47: Saving information through FastAPI

<details>
<summary>47A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the process of saving browser-submitted information to a database.
- Explain the responsibilities of form handling, validation and database execution.

</details>

<details>
<summary>47B. What is the next thing I should build?</summary>

**Prompt:**

- Create a user registration form that sends information to FastAPI and saves a record in SQLite.
- Use safe parameterized SQL.

</details>

<details>
<summary>47C. How do I tell it's working?</summary>

**Prompt:**

- Submit a new user and verify that the record appears in SQLite.
- Submit invalid information and verify that it is rejected.

</details>

#### Section 48: First database-backed web application

<details>
<summary>48A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how the components we have built work together.
- Review FastAPI, Python, SQLite, sqlite3 and PyPika.

</details>

<details>
<summary>48B. What is the next thing I should build?</summary>

**Prompt:**

- Build a simple web application that allows users to add, view, edit and delete records.
- Use our existing technologies and keep the HTML simple.

</details>

<details>
<summary>48C. How do I tell it's working?</summary>

**Prompt:**

- Provide an end-to-end test sequence covering all four operations.
- Verify that changes persist after restarting the application.

</details>

### Phase 6: Introducing htpy

**Objective:** Generate HTML directly from Python instead of using a separate template language.

#### Section 49: What is htpy?

<details>
<summary>49A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce htpy.
- Explain that it allows Python to construct HTML elements and pages.
- Compare generating HTML using Python functions with writing HTML in separate template files.
- Explain why we are choosing htpy rather than Jinja2.

</details>

<details>
<summary>49B. What is the next thing I should build?</summary>

**Prompt:**

- Install htpy.
- Create a simple Python function that generates a heading and paragraph.
- Display the resulting HTML through FastAPI.

</details>

<details>
<summary>49C. How do I tell it's working?</summary>

**Prompt:**

- Open the route in a browser and verify that the heading and paragraph display correctly.
- Explain how to inspect the generated HTML.

</details>

#### Section 50: Creating HTML elements

<details>
<summary>50A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how htpy represents HTML elements.
- Introduce element names, nested elements and text content.

</details>

<details>
<summary>50B. What is the next thing I should build?</summary>

**Prompt:**

- Use htpy to create a heading, paragraph, list and button.
- Explain the Python syntax.

</details>

<details>
<summary>50C. How do I tell it's working?</summary>

**Prompt:**

- Display the generated page in a browser and inspect the resulting HTML.
- Verify that the elements are nested correctly.

</details>

#### Section 51: HTML attributes

<details>
<summary>51A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain HTML attributes.
- Introduce IDs, classes, links, input types and form attributes.
- Explain how htpy represents these attributes.

</details>

<details>
<summary>51B. What is the next thing I should build?</summary>

**Prompt:**

- Create a link, button and form using htpy.
- Add appropriate attributes to each element.

</details>

<details>
<summary>51C. How do I tell it's working?</summary>

**Prompt:**

- Inspect the generated HTML and verify that all attributes have the expected values.
- Click the link and test the form.

</details>

#### Section 52: Nested HTML structures

<details>
<summary>52A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how webpages contain nested elements.
- Use an example of a page containing a header, navigation, main section and footer.

</details>

<details>
<summary>52B. What is the next thing I should build?</summary>

**Prompt:**

Create a Python function using htpy that generates a complete basic page layout.

</details>

<details>
<summary>52C. How do I tell it's working?</summary>

**Prompt:**

- Display the page and inspect the generated HTML.
- Verify that all sections appear in the correct order.

</details>

#### Section 53: Reusable page layouts

<details>
<summary>53A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain why applications reuse common page layouts.
- Introduce reusable Python functions and explain how they reduce duplication.

</details>

<details>
<summary>53B. What is the next thing I should build?</summary>

**Prompt:**

- Create a reusable layout function containing the application header, navigation, main content and footer.
- Use it on two different pages.

</details>

<details>
<summary>53C. How do I tell it's working?</summary>

**Prompt:**

- Open both pages.
- Verify that they share the same layout but display different main content.

</details>

#### Section 54: Reusable HTML components

<details>
<summary>54A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain reusable interface components.
- Use buttons, form fields and notification messages as examples.

</details>

<details>
<summary>54B. What is the next thing I should build?</summary>

**Prompt:**

- Create reusable htpy functions for buttons, form fields and notifications.
- Explain how each function accepts information and produces HTML.

</details>

<details>
<summary>54C. How do I tell it's working?</summary>

**Prompt:**

- Use the same components on multiple pages.
- Verify that changing the component function updates every place where it is used.

</details>

#### Section 55: Display database records with htpy

<details>
<summary>55A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how information retrieved from SQLite can be displayed as HTML.
- Introduce the idea of looping through database records while generating elements.

</details>

<details>
<summary>55B. What is the next thing I should build?</summary>

**Prompt:**

- Create a user table using htpy.
- Retrieve users from SQLite and generate one table row for each user.

</details>

<details>
<summary>55C. How do I tell it's working?</summary>

**Prompt:**

- Compare the records in SQLite with the rows displayed in the browser.
- Verify that all records appear correctly.

</details>

#### Section 56: Forms using htpy

<details>
<summary>56A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how htpy can generate HTML forms.
- Review input fields, labels, form actions and submission methods.

</details>

<details>
<summary>56B. What is the next thing I should build?</summary>

**Prompt:**

- Replace one existing HTML form with a form generated by htpy.
- Connect it to the existing FastAPI route.

</details>

<details>
<summary>56C. How do I tell it's working?</summary>

**Prompt:**

Submit the form and verify that FastAPI receives the information and processes it correctly.

</details>

#### Section 57: Generating partial HTML

<details>
<summary>57A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the difference between a complete HTML page and a small HTML fragment.
- Explain why returning only part of a page can be useful.

</details>

<details>
<summary>57B. What is the next thing I should build?</summary>

**Prompt:**

- Create a Python function that generates only the user list portion of our application.
- Create a FastAPI route that returns this fragment.

</details>

<details>
<summary>57C. How do I tell it's working?</summary>

**Prompt:**

Inspect the response and verify that it contains only the user list rather than a complete page.

</details>

#### Section 58: Consolidate htpy

<details>
<summary>58A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review how htpy generates HTML and how it integrates with FastAPI.
- Explain its advantages and limitations.

</details>

<details>
<summary>58B. What is the next thing I should build?</summary>

**Prompt:**

- Convert the remaining application pages to use htpy.
- Remove Jinja2 and unnecessary template files if any were introduced.

</details>

<details>
<summary>58C. How do I tell it's working?</summary>

**Prompt:**

- Test every application page and verify that all HTML is generated correctly.
- Confirm that no Jinja2 dependency remains.

</details>

### Phase 7: Introducing Chota

**Objective:** Give the application a consistent appearance without a complicated CSS framework.

#### Section 59: What is Chota?

<details>
<summary>59A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Chota as a lightweight CSS framework.
- Explain how a CSS framework provides predefined styles for common webpage elements.
- Compare Chota with writing all CSS ourselves and explain why we are choosing it instead of Tailwind.

</details>

<details>
<summary>59B. What is the next thing I should build?</summary>

**Prompt:**

- Add Chota's stylesheet to our application.
- Explain how the browser loads CSS from a stylesheet.

</details>

<details>
<summary>59C. How do I tell it's working?</summary>

**Prompt:**

- Display a basic page and verify that Chota's styles are being applied.
- Explain how to identify a missing stylesheet.

</details>

#### Section 60: Basic Chota styling

<details>
<summary>60A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how Chota styles common HTML elements.
- Introduce its basic typography, spacing and button styles.

</details>

<details>
<summary>60B. What is the next thing I should build?</summary>

**Prompt:**

- Style our homepage using Chota.
- Apply basic styling to headings, paragraphs, links and buttons.

</details>

<details>
<summary>60C. How do I tell it's working?</summary>

**Prompt:**

- Compare the page before and after Chota is applied.
- Verify that the styles load without additional build tools.

</details>

#### Section 61: Buttons and links

<details>
<summary>61A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how buttons and links differ.
- Introduce Chota's button styling and common button variations.

</details>

<details>
<summary>61B. What is the next thing I should build?</summary>

**Prompt:**

Create a small button library using HTML generated by htpy and classes provided by Chota.

</details>

<details>
<summary>61C. How do I tell it's working?</summary>

**Prompt:**

Display the buttons and verify their appearance, text and behaviour.

</details>

#### Section 62: Styling forms

<details>
<summary>62A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain form styling and why consistent labels, inputs and buttons matter.
- Introduce Chota's form-related styles.

</details>

<details>
<summary>62B. What is the next thing I should build?</summary>

**Prompt:**

- Style our registration and contact forms using Chota.
- Keep the HTML generation in htpy.

</details>

<details>
<summary>62C. How do I tell it's working?</summary>

**Prompt:**

- Test the forms at desktop and mobile widths.
- Verify that labels and inputs remain readable.

</details>

#### Section 63: Layout and grid

<details>
<summary>63A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain webpage layout and grid systems.
- Introduce Chota's layout utilities and responsive grid features.

</details>

<details>
<summary>63B. What is the next thing I should build?</summary>

**Prompt:**

Create a basic application layout with a header, navigation and content area using Chota.

</details>

<details>
<summary>63C. How do I tell it's working?</summary>

**Prompt:**

- View the layout at several screen widths.
- Verify that it remains readable and does not overflow.

</details>

#### Section 64: Navigation

<details>
<summary>64A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what application navigation is.
- Describe how users move between different pages.
- Explain the difference between navigation links and action buttons.

</details>

<details>
<summary>64B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple navigation menu using htpy and Chota.
- Include links to the homepage, dashboard and records page.

</details>

<details>
<summary>64C. How do I tell it's working?</summary>

**Prompt:**

Click every navigation link and verify that the correct page opens.

</details>

#### Section 65: Tables

<details>
<summary>65A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain HTML tables and when they are useful.
- Introduce table headings, rows and cells.

</details>

<details>
<summary>65B. What is the next thing I should build?</summary>

**Prompt:**

- Improve the appearance of our user table using Chota.
- Keep the table generated by htpy.

</details>

<details>
<summary>65C. How do I tell it's working?</summary>

**Prompt:**

Verify that table headings and records are aligned and readable at different screen widths.

</details>

#### Section 66: Notifications and messages

<details>
<summary>66A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how applications communicate success, warnings and errors to users.
- Introduce the idea of notification messages.

</details>

<details>
<summary>66B. What is the next thing I should build?</summary>

**Prompt:**

Create reusable notification components using htpy and Chota styles.

</details>

<details>
<summary>66C. How do I tell it's working?</summary>

**Prompt:**

- Display examples of success, warning and error notifications.
- Verify that each is understandable and visually distinguishable.

</details>

#### Section 67: Accessibility and visual clarity

<details>
<summary>67A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce web accessibility.
- Explain why applications should be usable by people with different abilities and assistive technologies.

</details>

<details>
<summary>67B. What is the next thing I should build?</summary>

**Prompt:**

- Review our forms, buttons, navigation and tables.
- Improve labels, contrast, keyboard accessibility and page structure.

</details>

<details>
<summary>67C. How do I tell it's working?</summary>

**Prompt:**

- Test navigation using only the keyboard.
- Verify that forms have labels and that important controls can receive keyboard focus.

</details>

#### Section 68: Consolidate Chota

<details>
<summary>68A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review how Chota provides styling and how it works with htpy.
- Explain which styling responsibilities belong to Chota and which belong to our own CSS.

</details>

<details>
<summary>68B. What is the next thing I should build?</summary>

**Prompt:**

- Apply consistent styling to every application page.
- Remove unnecessary custom CSS and any unused styling dependencies.

</details>

<details>
<summary>68C. How do I tell it's working?</summary>

**Prompt:**

- Review all pages for consistency.
- Verify that no Tailwind dependency or unnecessary frontend build system has been introduced.

</details>

### Phase 8: Introducing HTMX

**Objective:** Make the application interactive using server-generated HTML.

#### Section 69: What is HTMX?

<details>
<summary>69A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce HTMX.
- Explain how it allows HTML elements to send requests to the server and update part of a webpage.
- Explain how this differs from a normal page reload.

</details>

<details>
<summary>69B. What is the next thing I should build?</summary>

**Prompt:**

- Create a simple HTMX demonstration in our application.
- Use a button to request information from FastAPI and display the response.

</details>

<details>
<summary>69C. How do I tell it's working?</summary>

**Prompt:**

Click the button and verify that the requested content appears without a full-page reload.

</details>

#### Section 70: Adding HTMX

<details>
<summary>70A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how the browser loads and uses the HTMX library.
- Explain what an HTML attribute is and how HTMX uses attributes to describe requests.

</details>

<details>
<summary>70B. What is the next thing I should build?</summary>

**Prompt:**

- Add HTMX to our common page layout.
- Create a basic demonstration element using it.

</details>

<details>
<summary>70C. How do I tell it's working?</summary>

**Prompt:**

Inspect the browser network activity and verify that the HTMX request reaches FastAPI.

</details>

#### Section 71: Server-driven buttons

<details>
<summary>71A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how an HTML button can trigger a server request using HTMX.
- Introduce the idea of a response target.

</details>

<details>
<summary>71B. What is the next thing I should build?</summary>

**Prompt:**

- Create a button that requests a small HTML fragment from FastAPI.
- Generate the fragment using htpy.

</details>

<details>
<summary>71C. How do I tell it's working?</summary>

**Prompt:**

Click the button and verify that the response is inserted into the intended part of the page.

</details>

#### Section 72: Understanding HTMX attributes

<details>
<summary>72A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the HTMX attributes hx-get, hx-post, hx-target and hx-swap.
- Show what each one does.

</details>

<details>
<summary>72B. What is the next thing I should build?</summary>

**Prompt:**

- Create four small examples demonstrating these attributes.
- Explain the HTML and FastAPI code.

</details>

<details>
<summary>72C. How do I tell it's working?</summary>

**Prompt:**

Test each example separately and verify that the correct request is sent and the correct content is updated.

</details>

#### Section 73: HTMX forms

<details>
<summary>73A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how HTMX changes the way forms are submitted.
- Explain how the browser can send form data and receive an HTML response without reloading the whole page.

</details>

<details>
<summary>73B. What is the next thing I should build?</summary>

**Prompt:**

- Modify our user registration form to submit through HTMX.
- Generate the server response using htpy.

</details>

<details>
<summary>73C. How do I tell it's working?</summary>

**Prompt:**

Submit the form and verify that the new user appears without a complete page reload.

</details>

#### Section 74: HTMX validation feedback

<details>
<summary>74A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how server-side validation results can be returned as HTML.
- Explain why validation must happen on the server even when the browser performs its own checks.

</details>

<details>
<summary>74B. What is the next thing I should build?</summary>

**Prompt:**

- Modify the registration form to display validation messages using HTMX.
- Use FastAPI for validation and htpy to generate the messages.

</details>

<details>
<summary>74C. How do I tell it's working?</summary>

**Prompt:**

- Submit invalid information.
- Verify that useful error messages appear and that invalid records are not saved.

</details>

#### Section 75: Dynamic search

<details>
<summary>75A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how dynamic search works.
- Introduce the idea of sending search text to the server and returning matching records.

</details>

<details>
<summary>75B. What is the next thing I should build?</summary>

**Prompt:**

- Create a search field for our user list.
- Use HTMX to send search requests to FastAPI.
- Retrieve matching records from SQLite and generate the results using htpy.

</details>

<details>
<summary>75C. How do I tell it's working?</summary>

**Prompt:**

- Search for existing names, partial names and names that do not exist.
- Verify that results update correctly.

</details>

#### Section 76: Pagination

<details>
<summary>76A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain pagination.
- Describe why applications divide large collections of records into smaller pages.

</details>

<details>
<summary>76B. What is the next thing I should build?</summary>

**Prompt:**

- Create pagination for the user list.
- Use HTMX to request the next page and update the displayed records.

</details>

<details>
<summary>76C. How do I tell it's working?</summary>

**Prompt:**

- Create enough sample records to fill multiple pages.
- Verify that moving between pages displays the correct records without a full-page reload.

</details>

#### Section 77: Inline editing

<details>
<summary>77A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain inline editing.
- Describe how an application can allow someone to edit a record directly within a table or list.

</details>

<details>
<summary>77B. What is the next thing I should build?</summary>

**Prompt:**

- Allow a user record to be edited directly in our table.
- Use HTMX to display an editing form and submit the changes.

</details>

<details>
<summary>77C. How do I tell it's working?</summary>

**Prompt:**

Edit a record and verify that the new information appears in the table and persists in SQLite.

</details>

#### Section 78: Consolidate HTMX

<details>
<summary>78A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review the role of HTMX.
- Explain when we should use HTMX and when a normal page request is simpler.

</details>

<details>
<summary>78B. What is the next thing I should build?</summary>

**Prompt:**

- Review the application and implement any remaining useful server-driven interactions.
- Avoid adding unnecessary AJAX or JavaScript code.

</details>

<details>
<summary>78C. How do I tell it's working?</summary>

**Prompt:**

- Test forms, search, pagination and inline editing.
- Verify that every HTMX endpoint returns the correct HTML fragment.

</details>

### Phase 9: Introducing Alpine.js

**Objective:** Add small interactive features that do not require a server request.

#### Section 79: What is Alpine.js?

<details>
<summary>79A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce Alpine.js.
- Explain that it adds small interactive behaviours directly to HTML.
- Explain the difference between HTMX, which communicates with the server, and Alpine.js, which manages local browser interactions.

</details>

<details>
<summary>79B. What is the next thing I should build?</summary>

**Prompt:**

Create a small Alpine.js example that opens and closes a message when a button is clicked.

</details>

<details>
<summary>79C. How do I tell it's working?</summary>

**Prompt:**

- Open the page and test the button.
- Verify that the message appears and disappears without a server request.

</details>

#### Section 80: Adding Alpine.js

<details>
<summary>80A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how Alpine.js is loaded in the browser.
- Introduce its basic declarative HTML attributes.

</details>

<details>
<summary>80B. What is the next thing I should build?</summary>

**Prompt:**

- Add Alpine.js to our common application layout.
- Create a simple interactive component.

</details>

<details>
<summary>80C. How do I tell it's working?</summary>

**Prompt:**

- Verify that the component responds to user actions.
- Check the browser console for errors.

</details>

#### Section 81: Dropdown menus

<details>
<summary>81A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how dropdown menus work.
- Introduce the idea of an open or closed state.

</details>

<details>
<summary>81B. What is the next thing I should build?</summary>

**Prompt:**

- Create a dropdown menu using Alpine.js and Chota.
- Allow the menu to open and close.

</details>

<details>
<summary>81C. How do I tell it's working?</summary>

**Prompt:**

- Click the menu button several times.
- Verify that the menu opens and closes correctly and can be operated using the keyboard.

</details>

#### Section 82: Modal dialogs

<details>
<summary>82A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a modal dialog is and when applications use one.
- Explain the importance of keyboard focus and accessible controls.

</details>

<details>
<summary>82B. What is the next thing I should build?</summary>

**Prompt:**

- Create a modal dialog using Alpine.js.
- Allow the user to open and close it.

</details>

<details>
<summary>82C. How do I tell it's working?</summary>

**Prompt:**

Verify that the modal opens and closes, and that keyboard users can interact with it appropriately.

</details>

#### Section 83: Tabs and accordions

<details>
<summary>83A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain tabs and accordions.
- Describe how they organize information without displaying everything simultaneously.

</details>

<details>
<summary>83B. What is the next thing I should build?</summary>

**Prompt:**

Create a tab interface and an expandable accordion using Alpine.js.

</details>

<details>
<summary>83C. How do I tell it's working?</summary>

**Prompt:**

- Select each tab and expand and collapse each section.
- Verify that the correct content is displayed.

</details>

#### Section 84: Confirmation dialogs

<details>
<summary>84A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain why applications ask users to confirm destructive actions such as deleting records.
- Explain the difference between showing a dialog and performing the deletion.

</details>

<details>
<summary>84B. What is the next thing I should build?</summary>

**Prompt:**

- Add a delete confirmation dialog to our records table.
- Use Alpine.js to control the dialog and HTMX to send the deletion request.

</details>

<details>
<summary>84C. How do I tell it's working?</summary>

**Prompt:**

- Test cancelling and confirming deletion.
- Verify that cancelling leaves the record unchanged and confirming removes it from SQLite.

</details>

#### Section 85: Browser-side state

<details>
<summary>85A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what application state means.
- Distinguish between temporary browser state, information on the server and permanent database information.

</details>

<details>
<summary>85B. What is the next thing I should build?</summary>

**Prompt:**

- Create a small Alpine.js component that remembers whether a panel is open.
- Explain why this temporary state does not need to be saved to SQLite.

</details>

<details>
<summary>85C. How do I tell it's working?</summary>

**Prompt:**

Interact with the component and verify that its display changes without sending a server request.

</details>

#### Section 86: Improve frontend interactions

<details>
<summary>86A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review the types of interactions appropriate for Alpine.js.
- Explain why simple browser interactions should not automatically involve the server.

</details>

<details>
<summary>86B. What is the next thing I should build?</summary>

**Prompt:**

- Review our application and improve dropdowns, dialogs and small interface interactions.
- Only add Alpine.js where it genuinely improves usability.

</details>

<details>
<summary>86C. How do I tell it's working?</summary>

**Prompt:**

Test each interaction and verify that unnecessary server requests are not being made.

</details>

#### Section 87: Understand frontend responsibilities

<details>
<summary>87A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the responsibilities of HTML, htpy, Chota, HTMX and Alpine.js.
- Give examples of when each should be used.

</details>

<details>
<summary>87B. What is the next thing I should build?</summary>

**Prompt:**

- Review the frontend code and organize it according to these responsibilities.
- Avoid duplicating functionality.

</details>

<details>
<summary>87C. How do I tell it's working?</summary>

**Prompt:**

Demonstrate that a typical form submission uses HTMX, a dropdown uses Alpine.js and the HTML is generated by htpy.

</details>

#### Section 88: Complete the interactive application

<details>
<summary>88A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review how all the frontend technologies work together.
- Explain the complete flow from browser interaction to server response.

</details>

<details>
<summary>88B. What is the next thing I should build?</summary>

**Prompt:**

- Complete the application's interactive features.
- Ensure forms, search, pagination, editing, menus and dialogs work together.

</details>

<details>
<summary>88C. How do I tell it's working?</summary>

**Prompt:**

- Run a complete interactive application test.
- Identify any unfinished or broken functionality before moving on.

</details>

### Phase 10: Security, testing and deployment

**Objective:** Make the application safe, testable and available to users.

#### Section 89: Understanding authentication

<details>
<summary>89A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain authentication.
- Introduce user accounts, login credentials and identity verification.
- Explain the difference between authentication and authorization.

</details>

<details>
<summary>89B. What is the next thing I should build?</summary>

**Prompt:**

- Design the registration and login workflow for our application.
- Identify the information required and the screens involved.
- Do not implement password handling yet.

</details>

<details>
<summary>89C. How do I tell it's working?</summary>

**Prompt:**

Walk through the proposed login process and identify the expected outcomes for valid and invalid credentials.

</details>

#### Section 90: Secure registration and login

<details>
<summary>90A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain password hashing.
- Explain why applications must not store readable passwords.
- Introduce a reputable password-hashing library and explain the difference between hashing and encryption.

</details>

<details>
<summary>90B. What is the next thing I should build?</summary>

**Prompt:**

- Implement registration and login.
- Store user accounts in SQLite and store only securely hashed passwords.
- Use our existing FastAPI and htpy architecture.

</details>

<details>
<summary>90C. How do I tell it's working?</summary>

**Prompt:**

- Test registration, successful login, incorrect passwords and duplicate email addresses.
- Verify that passwords are never stored in readable form.

</details>

#### Section 91: Sessions and permissions

<details>
<summary>91A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how sessions allow applications to remember logged-in users.
- Introduce session cookies and basic permissions.
- Explain how authentication differs from authorization.

</details>

<details>
<summary>91B. What is the next thing I should build?</summary>

**Prompt:**

- Implement secure session handling.
- Protect private application pages and create a basic distinction between ordinary users and administrators.

</details>

<details>
<summary>91C. How do I tell it's working?</summary>

**Prompt:**

- Test access while logged out, logged in as an ordinary user and logged in as an administrator.
- Verify that permissions are enforced by the backend.

</details>

#### Section 92: Web application security

<details>
<summary>92A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain common web application security risks.
- Introduce SQL injection, cross-site scripting, cross-site request forgery, weak passwords and insecure cookies.
- Use plain-English examples.

</details>

<details>
<summary>92B. What is the next thing I should build?</summary>

**Prompt:**

- Review our application and implement appropriate protections.
- Check parameterized SQL, safe HTML generation, CSRF protection, session settings and password handling.
- Explain every security change.

</details>

<details>
<summary>92C. How do I tell it's working?</summary>

**Prompt:**

- Create a security testing checklist.
- Verify that user input is handled safely, unauthorized users cannot access private pages and state-changing requests have CSRF protection.

</details>

#### Section 93: Introduction to pytest

<details>
<summary>93A. What is the next concept I need to understand?</summary>

**Prompt:**

- Introduce pytest.
- Explain what automated testing is and why developers use tests.
- Introduce test functions, assertions and test results.

</details>

<details>
<summary>93B. What is the next thing I should build?</summary>

**Prompt:**

- Install pytest and create a simple test for one of our Python functions.
- Explain the test and the assertion.

</details>

<details>
<summary>93C. How do I tell it's working?</summary>

**Prompt:**

Run pytest and explain how to interpret passed and failed tests.

</details>

#### Section 94: Testing the application

<details>
<summary>94A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the difference between unit tests and integration tests.
- Explain which parts of our application each type should check.
- Explain why tests should be able to run repeatedly against a known temporary database.
- Do not introduce HTTP clients or browser automation yet.

</details>

<details>
<summary>94B. What is the next thing I should build?</summary>

**Prompt:**

- Create tests for:
  - Database operations.
  - Input validation functions.
  - Password hashing and verification functions.
  - Record creation, editing and deletion at the database level.
- Use a separate temporary SQLite database for tests.
- Make each test create the data it needs and start from a known state.

</details>

<details>
<summary>94C. How do I tell it's working?</summary>

**Prompt:**

- Run the complete test suite.
- Explain every failure and help me fix it before continuing.

</details>

#### Section 95: Testing client-server interactions

<details>
<summary>95A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain what a client-server interaction is in our application: a client sends an HTTP request, FastAPI runs the route, the route uses SQLite, and the server sends a response.
- Explain why testing a Python function directly does not prove that the route, form handling, validation, database access and response work together.
- Introduce a test client: a Python object that sends HTTP requests to our application and returns the response without using a real browser.
- Explain requests, responses, status codes, response bodies and redirects in plain English.
- Explain why client-server tests should use a temporary database and a known starting state.
- Explain what these tests can catch (route paths, HTTP methods, form field names, validation, status codes and database changes) and what they cannot catch (JavaScript, HTMX updates, Alpine.js behaviour and visual appearance).
- Do not introduce browser automation yet.

**Example answer:**

The quickest way to see the difference is to follow one request.

A **client-server interaction** begins when the client — a browser or a test client — sends an **HTTP request**: a method such as GET or POST, a path such as `/register`, and sometimes form fields. FastAPI receives the request, finds the route that matches that method and path, runs the Python function for the route, and that function may query SQLite. FastAPI then builds an **HTTP response**: a status code, some headers and usually a **response body**, which is the HTML or other content sent back.

A **redirect** is a response that tells the client to make a second request to a different address. After a successful registration, for example, the server may reply with status **303** and a `Location: /login` header, meaning "the work is done; now go here." The browser follows that instruction automatically, which is why the address bar changes.

A unit test calls a Python function directly. That proves the function's own logic, but it does not prove that the route is registered at the right path, that the form field names match the function's parameters, that the response has the expected status code, or that the database write actually happened. Those are exactly the mistakes beginners make most often. A **test client** is a Python object, supplied by FastAPI and built on the `httpx` library, that sends HTTP requests to our application and returns the response without opening a browser. It exercises the whole server-side path.

Client-server tests should use a **temporary database** for two reasons. First, tests must never damage real data. Second, each test should start from a **known state**, so a failure means the code is wrong rather than "someone left a record behind." The fixture creates the temporary database, points the application at it, and removes it afterwards.

These tests **can catch**: wrong route paths, wrong HTTP methods, mismatched form field names, missing validation, incorrect status codes and missing database changes. They **cannot catch**: JavaScript errors, HTMX updates, Alpine.js behaviour or visual appearance, because no browser runs the page. Those are simply outside the reach of an HTTP test. For now, we prove the server side through HTTP.

</details>

<details>
<summary>95B. What is the next thing I should build?</summary>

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
<summary>95C. How do I tell it's working?</summary>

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

#### Section 96: Driving the browser from Python with Playwright

<details>
<summary>96A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain browser automation: a Python program controls a real browser, which sends real requests to our running FastAPI application and runs the page's HTML, CSS, HTMX and Alpine.js.
- Introduce Playwright, a modern, widely used browser automation library with a Python API. Explain that it can drive Chromium, Firefox and WebKit.
- Explain the difference between the HTTP tests from the previous section and browser tests: HTTP tests never run JavaScript; browser tests see what a user sees.
- Introduce browser, page, locator, action, expectation, headless mode and auto-waiting.
- Explain why browser tests are slower and more fragile than HTTP tests, and why they should be reserved for behaviour that only a browser can verify: HTMX updates, Alpine.js interactions, JavaScript errors and visible layout.
- Explain why waiting for a condition is better than sleeping for a fixed number of seconds.
- Explain that the application server must be running while the browser tests run.

**Example answer:**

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
<summary>96B. What is the next thing I should build?</summary>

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
<summary>96C. How do I tell it's working?</summary>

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

#### Section 97: Understanding hosting

<details>
<summary>97A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain web application hosting.
- Introduce servers, hosting providers, public addresses and deployment.
- Explain the difference between running an application on my computer and making it available to other people.

</details>

<details>
<summary>97B. What is the next thing I should build?</summary>

**Prompt:**

- Research a beginner-friendly hosting option that supports Python and FastAPI.
- Explain the requirements and costs before recommending a deployment approach.
- Do not assume I understand server administration.

</details>

<details>
<summary>97C. How do I tell it's working?</summary>

**Prompt:**

- Explain how to verify that a hosted application is accessible through its public address.
- Describe how to distinguish a successful deployment from a server error.

</details>

#### Section 98: Preparing for production

<details>
<summary>98A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain the difference between development and production configuration.
- Introduce secret keys, environment variables, database file locations, logging and error handling.

</details>

<details>
<summary>98B. What is the next thing I should build?</summary>

**Prompt:**

- Prepare our application for deployment.
- Review settings, static files, database locations, secure cookies and application startup.
- Do not introduce Docker or additional infrastructure unless it is required.

</details>

<details>
<summary>98C. How do I tell it's working?</summary>

**Prompt:**

- Run the application using production-like settings.
- Verify that secrets are not exposed, errors are handled appropriately and the database is stored in the intended persistent location.

</details>

#### Section 99: Deployment and backups

<details>
<summary>99A. What is the next concept I need to understand?</summary>

**Prompt:**

- Explain how deployment works and why a database backup is important.
- Explain SQLite's strengths and limitations, particularly around simultaneous writes and storage persistence on hosting services.

</details>

<details>
<summary>99B. What is the next thing I should build?</summary>

**Prompt:**

- Guide me through deploying our application.
- Set up an appropriate persistent location for the SQLite database and document how to back it up and restore it.

</details>

<details>
<summary>99C. How do I tell it's working?</summary>

**Prompt:**

- Test the public application.
- Create a record, restart or redeploy the application as appropriate, and verify that the record remains available.
- Test restoring a backup in a safe environment.

</details>

#### Section 100: Final review and documentation

<details>
<summary>100A. What is the next concept I need to understand?</summary>

**Prompt:**

- Review the complete application architecture.
- Explain how every technology contributes to the final application.
- Identify the most important things I should understand to maintain the application independently.

</details>

<details>
<summary>100B. What is the next thing I should build?</summary>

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

</details>

<details>
<summary>100C. How do I tell it's working?</summary>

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

</details>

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
