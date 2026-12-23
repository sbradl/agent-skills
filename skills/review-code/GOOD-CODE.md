# Good code

These rules hold while writing code and while reviewing it. The measure is a **human reader**: someone who opens this code for the first time and finds no surprises in it.

## What good code looks like

- **No surprises.** A method does what its name says and nothing more. It has no hidden side effects.
- **Small methods.** A method fits comfortably on a small screen.
- **One level of abstraction** per method. A reader can stop at any level and trust the names below it. A split has gone too far when the reader must jump into the parts to understand the level they are on. Then bring the parts together first, and split again along better lines.
- **One place per rule.** No rule is written down twice.
- **Fits the architecture** described in `docs/architecture.md`: things are where they belong, dependencies are allowed ones, and nothing goes against the reasoning behind a decision. Exceptions listed there are fine.
- **Speaks the language.** Names use the glossary's terms.
- **Hardly any comments.** A comment explains why, where the code cannot. A comment that says what the code does goes; so does one that contradicts it.
- **Easy to follow.** Guard clauses replace nested conditions. Named variables and constants explain expressions. Parameters are explicit. Blank lines separate the parts of a method.
- **In a helpful order.** The code comes in the order a reader needs it. Things that change together sit together.
- **Same things look the same.** A reader takes a difference in form for a difference in meaning.
- **No dead code.**
- **Loose coupling.** A change in one place does not force changes in others.

Several of these come from *Tidy First?* (Kent Beck).

## What good tests look like

The rules for production code hold for tests too. In addition:

- **One behaviour per test.**
- **Arrange, Act, Assert**, visible as three parts. An Arrange that several tests share may move out, for example into the constructor of the test class.
