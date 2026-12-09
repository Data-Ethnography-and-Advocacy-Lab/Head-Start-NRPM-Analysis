#let poster(
  title: none,
  date: none,
  subtitle: none,
  authors: (),
  thanks: none,
  code-repo:none,
  num_columns: 3,
  content,
) = {
  set page(
    width: 36in,
    height: 24in,
    margin: (top: 4in, bottom: 2in, x: 2in),
    header: {
        set text(size: 48pt, weight: "bold", fill: white)
        rect(  
          width: 100%,
          height: 100%,
          outset: (x: 15%),
          inset: (bottom: 0.5in),
          fill: rgb("#2274A5"),
          align(center + bottom)[
              #text(
                title,
                font: "Roboto",
                size: 48pt,
                fill: white,
                weight: "bold",
              ) \
              #text(
                [#authors.join(", ")],
                size: 30pt, 
                fill: white,
              )
            ]
          )
    },
    header-ascent: 1in,
    )
  set text(
    lang: "en",
    region: "US",
    font: "Lato",
    size: 16pt,
  )
  show heading: it => {
    let sizes = (
      "1": 24pt, // Heading level 1
      "2": 20pt, // Heading level 2
    )
    let level = str(it.level)
    let size = sizes.at(level)
    let formatted_heading = if level == "1" { upper(it) } else { it }
    let alignment = left

    set text(
      size: size,
      fill: rgb("#2274A5"),
      font: "Roboto",
      weight: "bold",
    )
    align(alignment)[#formatted_heading]
  }

  show: columns.with(num_columns, gutter: 64pt)
  
  content
  
  grid(
    columns: (3fr, 2fr),
    gutter: 10pt,
    [#image("logo.png", width: 6in)],
    [#image("qrcode_github.png", width: 4in)]

  )
    
}

#let headline-box(stat-text: "", summary-text: "") = {
  let top_box = box(
    radius: 4pt,
    width: 100%,
    height: 2in,
    fill: rgb("#dcdcdc"),
    stroke: (left: 4pt + rgb("#2274A5")),
    inset: (x: 20pt, y: 20pt),
    align(left + horizon)[
      #text(font: "Roboto", fill: rgb("#2274A5"), weight: "bold", size: 30pt)[#stat-text] \
      #text(fill: black, weight: "bold", size: 20pt)[#summary-text]
    ],
  )

  top_box
}
