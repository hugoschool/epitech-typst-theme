#import "annotations.typ": *
#import "colors.typ"
#import "decoration.typ"
#import "utils.typ"

// Used to set either subject or slides mode
#let THEME_MODE = state("theme_mode", none)

#let epitech-underscore(content, underscore_color: colors.orange) = {
  [
    #content
    #h(0fr, weak: true)
    #text("_", fill: underscore_color)
  ]
}

#let epitech-title(content, underscore_color: colors.orange) = {
  show title: set block(below: 0pt)
  title(epitech-underscore(content, underscore_color: underscore_color))
}

#let epitech-subtitle(content, underscore_color: colors.green) = {
  heading(
    [
      #text("<", fill: underscore_color)
      #content
      #text("/>", fill: underscore_color)
    ],
    level: 2,
    outlined: false,
  )
}

#let version-block(version_text: none) = [
  #if version_text != none {
    place(
      center + top,
      [
        #version_text
      ],
      dy: 10pt,
    )
  }
]

#let terminal(content) = [
  #show grid: set block(breakable: false)

  #grid(
    rows: 2,
    rect(width: 100%, fill: rgb(229, 229, 229))[
      #grid(
        rows: 1,
        columns: 3,
        gutter: 1fr,
        [#text([∇], fill: gray)],
        // Add padding to remedy the page margin
        [#pad("Terminal", left: 30pt)],
        [#text([`—  +  x`], fill: gray)]
      )
    ],
    rect(width: 100%, fill: rgb(7, 54, 66))[
      #set text(fill: white)

      #show raw.where(block: true): set block(fill: rgb(7, 54, 66))
      // Remove most padding from code blocks
      // Why -5pt instead of -10pt? Anything > -5pt completely breaks
      // the padding and seems to be reversing it to 100% width
      #show raw.where(block: true): it => pad(it, -5pt)

      #content
    ]
  )
]

#let default(doc) = [
  #let raw-background = rgb(235, 235, 235);

  #show title: set text(font: "Anton")
  #show link: set text(fill: colors.blue)

  #set text(font: "IBM Plex Sans")

  #show raw.where(block: false): it => highlight(
    it,
    fill: raw-background,
  )

  // Codeblocks
  #show raw.where(block: true): it => pad(
    it,
    10pt
  )
  #show raw.where(block: true): set block(
    fill: rgb(248, 250, 252),
  )

  #let list-padding = 15pt;

  #show list: it => pad(
    it,
    left: list-padding,
  )
  #show enum: it => pad(
    it,
    left: list-padding,
  )

  #doc
]
