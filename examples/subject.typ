// /!\ PLEASE READ README.md AT THE ROOT BEFORE TESTING
//
#import "../src/entry.typ": *
#show: subject-default

#set document(title: "DEMO", description: "FULL DEMO OF THE SYNTAX")

#subject-title-page(image: image("image.png", width: 400pt))

#subject-page([
  #outline()
])

#subject-page([
  = DEMO

  == Common text formatting

  This is NOT standard Markdown, it is #link("https://typst.app")[Typst] actually with *bold*, #text("italic", style: "italic") and `backticks`.

  #linebreak()

  Here's a codeblock:

  ```c
  #include <stdio.h>

  int main(void)
  {
    printf("Automatic syntax highlighting!\n")
    return 0;
  }
  ```

  === This is a level 3 header title

  ==== This is a level 4 header title

  #lorem(50)

  #note("Note between text!")

  #lorem(15)
])

#subject-page([
  == Terminals

  #terminal(
    "$> echo \"This is the most simple terminal!\""
  )

  // Taken from GNU coreutils
  #terminal(```bash
  $ ls --help
  Usage: ls [OPTION]... [FILE]...
  List information about the FILEs (the current directory by default).
  Sort entries alphabetically if none of -cftuvSUX nor --sort is specified.
  ```)

  #terminal(```rust
  fn main() {
    println!("Hello world!")
  }
  ```)

  #terminal([
    ```bash
    $ cat python.py
    ```
    ```python
    from random import randint

    print(f"Hello world! {randint(0, 42)}")
    ```
    ```bash
    $ cat program.c
    ```
    ```c
    #include <stdio.h>

    int main(void) {
      printf("Hello world!");
      return 0;
    }
    ```
  ])
])

#subject-page([
  = Lists

  == Unordered

  Unordered list using `list`

  - a
  - b
  - c

  == Ordered

  Ordered list using `enum`

  1. one
  2. two
  3. three

  #note([
    Use them in annotations:
    + maybe
    + like
    - this
      - it's
        - kind
          - of fun!
  ])
])

#subject-page([
  = Annotations

  #note("note")
  #note("very lengthy note with lots of unimportant informations that goes absolutely nowhere!")
  #note(
    [
      Just because I don't care doesn't mean I don't understand - 103cipher \
      \
      \
      The quick brown fox jumps over the lazy dog - I  do not know the source...
    ]
  )
  #tip("tip")
  #important("important")
  #warning("warning")
  #caution("caution")
  #note([
    very \
    long \
    note \
    note \
    note \
    note \
    note \
    note \
    note \
    note \
    note
  ])
])

#subject-page([
  ==== this is going to be very long

  #lorem(720)

  #linebreak()

  welcome to another page!

  #for _ in range(15) {
    linebreak()
  }

  // The note is at the limit of the page
  #note(lorem(256))

  #lorem(156)

  #terminal(```
  Hello
  world
  this
  is
  a
  long
  terminal!
  ```)
])

#subject-final-page(version_text: "1.0.0")
