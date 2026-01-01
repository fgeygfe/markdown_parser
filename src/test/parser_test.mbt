///|
test "parse heading" {
  let markdown = "# Hello"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([Heading({ level: 1, content: [Text(\"Hello\")] })])",
  )
}

///|
test "parse paragraph" {
  let markdown = "This is a paragraph."
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([Paragraph([Text(\"This is a paragraph.\")])])",
  )
}

///|
test "parse bold text" {
  let markdown = "This is **bold** text"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([Paragraph([Text(\"This is \"), Strong([Text(\"bold\")]), Text(\" text\")])])",
  )
}

///|
test "parse italic text" {
  let markdown = "This is *italic* text"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([Paragraph([Text(\"This is \"), Emphasis([Text(\"italic\")]), Text(\" text\")])])",
  )
}

///|
test "parse code block" {
  let markdown = "```python\nprint(\"hello\")\n```"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([CodeBlock({ language: Some(\"python\"), code: \"print(\\\"hello\\\")\\n\" })])",
  )
}

///|
test "parse list" {
  let markdown = "- Item 1\n- Item 2"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([List({ ordered: false, items: [ListItem({ content: [Paragraph([Text(\"Item 1\")])] }), ListItem({ content: [Paragraph([Text(\"Item 2\")])] })] })])",
  )
}

///|
test "parse link" {
  let markdown = "[Link text](https://example.com)"
  let tokens = @lexer.tokenize(markdown)
  let mut index = 0
  fn read_token() -> (@parser.Token, Int, Int) {
    if index < tokens.length() {
      let token = tokens[index]
      index += 1
      token
    } else {
      (@parser.EOF, 0, 0)
    }
  }

  let result = @parser.markdown_document(read_token, 0)
  inspect(
    result,
    content="Document([Paragraph([Link({ text: [Text(\"Link text\")], url: \"https://example.com\", title: None })])])",
  )
}
