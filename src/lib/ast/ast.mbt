///|
pub(all) enum Node {
  Document(Array[Block])
  Heading(Heading)
  Paragraph(Array[Inline])
  List(List)
  CodeBlock(CodeBlock)
  BlockQuote(Array[Block])
  HorizontalRule
  Table(Table)
} derive(Eq, Compare)

///|
pub(all) enum Block {
  Heading(Heading)
  Paragraph(Array[Inline])
  List(List)
  CodeBlock(CodeBlock)
  BlockQuote(Array[Block])
  HorizontalRule
  Table(Table)
} derive(Eq, Compare)

///|
pub(all) enum Inline {
  Text(String)
  Code(String)
  Strong(Array[Inline])
  Emphasis(Array[Inline])
  Link(Link)
  Image(Image)
  LineBreak
} derive(Eq, Compare)

///|
pub(all) struct Heading {
  level : Int // 1-6
  content : Array[Inline]
} derive(Eq, Compare)

///|
pub(all) struct List {
  ordered : Bool
  items : Array[ListItem]
} derive(Eq, Compare)

///|
pub(all) struct ListItem {
  content : Array[Block]
} derive(Eq, Compare)

///|
pub(all) struct CodeBlock {
  language : String?
  code : String
} derive(Eq, Compare)

///|
pub(all) struct Link {
  text : Array[Inline]
  url : String
  title : String?
} derive(Eq, Compare)

///|
pub(all) struct Image {
  alt : String
  url : String
  title : String?
} derive(Eq, Compare)

///|
pub(all) struct Table {
  headers : Array[Array[Inline]]
  rows : Array[Array[Array[Inline]]]
  alignments : Array[Alignment]
} derive(Eq, Compare)

///|
pub(all) enum Alignment {
  Left
  Center
  Right
  None
} derive(Eq, Compare)

// Show implementations

///|
pub impl Show for Node with output(self, logger) {
  match self {
    Document(blocks) =>
      for block in blocks {
        block.output(logger)
        logger.write_string("\n")
      }
    Heading(h) => h.output(logger)
    Paragraph(inlines) =>
      for inline in inlines {
        inline.output(logger)
      }
    List(list) => list.output(logger)
    CodeBlock(cb) => cb.output(logger)
    BlockQuote(blocks) => {
      logger.write_string("> ")
      for block in blocks {
        block.output(logger)
      }
    }
    HorizontalRule => logger.write_string("---\n")
    Table(table) => table.output(logger)
  }
}

///|
pub impl Show for Block with output(self, logger) {
  match self {
    Heading(h) => h.output(logger)
    Paragraph(inlines) => {
      for inline in inlines {
        inline.output(logger)
      }
      logger.write_string("\n")
    }
    List(list) => list.output(logger)
    CodeBlock(cb) => cb.output(logger)
    BlockQuote(blocks) => {
      logger.write_string("> ")
      for block in blocks {
        block.output(logger)
      }
    }
    HorizontalRule => logger.write_string("---\n")
    Table(table) => table.output(logger)
  }
}

///|
pub impl Show for Inline with output(self, logger) {
  match self {
    Text(text) => logger.write_string(text)
    Code(code) => {
      logger.write_string("`")
      logger.write_string(code)
      logger.write_string("`")
    }
    Strong(content) => {
      logger.write_string("**")
      for inline in content {
        inline.output(logger)
      }
      logger.write_string("**")
    }
    Emphasis(content) => {
      logger.write_string("*")
      for inline in content {
        inline.output(logger)
      }
      logger.write_string("*")
    }
    Link(link) => {
      logger.write_string("[")
      for inline in link.text {
        inline.output(logger)
      }
      logger.write_string("](")
      logger.write_string(link.url)
      match link.title {
        Some(title) => {
          logger.write_string(" \"")
          logger.write_string(title)
          logger.write_string("\"")
        }
        None => ()
      }
      logger.write_string(")")
    }
    Image(img) => {
      logger.write_string("![")
      logger.write_string(img.alt)
      logger.write_string("](")
      logger.write_string(img.url)
      match img.title {
        Some(title) => {
          logger.write_string(" \"")
          logger.write_string(title)
          logger.write_string("\"")
        }
        None => ()
      }
      logger.write_string(")")
    }
    LineBreak => logger.write_string("\n")
  }
}

///|
pub impl Show for Heading with output(self, logger) {
  for _ in 0..<self.level {
    logger.write_string("#")
  }
  logger.write_string(" ")
  for inline in self.content {
    inline.output(logger)
  }
  logger.write_string("\n")
}

///|
pub impl Show for List with output(self, logger) {
  let mut index = 1
  for item in self.items {
    if self.ordered {
      logger.write_string(index.to_string())
      logger.write_string(". ")
    } else {
      logger.write_string("- ")
    }
    for block in item.content {
      block.output(logger)
    }
    index += 1
  }
}

///|
pub impl Show for CodeBlock with output(self, logger) {
  logger.write_string("```")
  match self.language {
    Some(lang) => logger.write_string(lang)
    None => ()
  }
  logger.write_string("\n")
  logger.write_string(self.code)
  logger.write_string("\n```\n")
}

///|
pub impl Show for Table with output(self, logger) {
  // 输出表头
  for i = 0; i < self.headers.length(); i = i + 1 {
    if i > 0 {
      logger.write_string(" | ")
    }
    let header = self.headers[i]
    for inline in header {
      inline.output(logger)
    }
  }
  logger.write_string("\n")

  // 输出对齐行
  for i = 0; i < self.alignments.length(); i = i + 1 {
    if i > 0 {
      logger.write_string(" | ")
    }
    let align = self.alignments[i]
    match align {
      Left => logger.write_string(":---")
      Center => logger.write_string(":---:")
      Right => logger.write_string("---:")
      None => logger.write_string("---")
    }
  }
  logger.write_string("\n")

  // 输出数据行
  for row in self.rows {
    for i = 0; i < row.length(); i = i + 1 {
      if i > 0 {
        logger.write_string(" | ")
      }
      let cell = row[i]
      for inline in cell {
        inline.output(logger)
      }
    }
    logger.write_string("\n")
  }
}
