///|
fn main {
  let markdown = "# Hello World\n\nThis is a **bold** text and this is *italic*.\n\n- Item 1\n- Item 2\n\n```python\nprint(\"Hello\")\n```\n\n[Link](https://example.com)"
  println("=== Markdown Parser Demo ===")
  println("Input:")
  println(markdown)
  println("")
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

  try @parser.markdown_document(read_token, 0) catch {
    err => {
      println("Parse error: " + err.to_string())
      return
    }
  } noraise {
    result => {
      println("✅ Parsing successful!")
      println("")
      println("AST:")
      println(result.to_string())
      println("")
      println("Run `moon test` to see comprehensive test examples!")
    }
  }
}
