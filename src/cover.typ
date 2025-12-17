#import "design.typ": *

#let project(
  work_type: "Практичне заняття",
  number: "", 
  discipline: "",
  topic: "",
  student_name: "",
  teacher_name: "",
  year: "2025",
  extra_info: (:),
  body
) = {
  set page(
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 1.5cm),
    )


  set text(font: BodyFont, lang: "uk")

  align(center)[
    #set text(size: 10pt, weight: "medium")
    МІНІСТЕРСТВО ОСВІТИ І НАУКИ УКРАЇНИ \
    «КИЇВСЬКИЙ ПОЛІТЕХНІЧНИЙ ІНСТИТУТ \ імені ІГОРЯ СІКОРСЬКОГО» \
    \
    #text(size: 10pt)[НАЦІОНАЛЬНИЙ ТЕХНІЧНИЙ УНІВЕРСИТЕТ УКРАЇНИ]
  ]

  v(2fr)

  align(center)[
    #text(size: 26pt, weight: "extrabold")[#work_type №#number] \
    \
    #text(size: 14pt)[з дисципліни "#discipline"]
  ]

  v(1fr)

  align(center)[
    #block(width: 85%)[
      #text(weight: "bold", size: 14pt)[Тема:] \
      #topic
      
      #for (key, value) in extra_info {
        v(1em)
        text(weight: "bold", size: 14pt)[#key:]
        linebreak()
        value
      }
    ]
  ]

  v(3fr)

  align(right)[
    #block(width: auto, align(left)[
      #set text(size: 12pt)
      _Виконав:_
      #linebreak()
      #student_name
      #linebreak()
      #linebreak()
      _Перевірив:_ 
      #linebreak()
      #teacher_name
    ])
  ]

  v(2fr)
  align(center)[Київ – #year]
  pagebreak()

  apply_style(body)
}

#let blank(
  title: "",
  body
) = {
  set page(
    margin: (top: 2cm, bottom: 2cm, left: 2.5cm, right: 1.5cm),
  )

  set text(font: BodyFont, lang: "uk")


  align(center)[
    #text(size: 26pt, weight: "extrabold")[#title]
  ]

  apply_style(body)
}