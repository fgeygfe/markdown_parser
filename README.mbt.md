# Markdown Parser

一个使用 [MoonBit 语言](https://www.moonbitlang.com/) 实现的轻量级 Markdown 解析器，包含完整的词法分析器（Lexer）和语法分析器（Parser）。

[![License](https://img.shields.io/badge/license-Apache--2.0-blue.svg)](LICENSE)
[![MoonBit](https://img.shields.io/badge/MoonBit-0.1.0-orange.svg)](https://www.moonbitlang.com/)

## ✨ 特性

- 🚀 **完整的 Markdown 解析** - 支持标准 Markdown 语法元素
- 🔧 **基于 MoonYacc** - 使用 LR 语法分析器生成器构建
- ⚡ **基于 MoonLex** - 使用 moonlex 词法分析器生成器，高效且易维护
- 🌳 **AST 生成** - 将 Markdown 解析为抽象语法树（Abstract Syntax Tree）
- ✅ **全面测试** - 包含多个测试用例，覆盖各种 Markdown 结构
- 📦 **模块化设计** - 清晰的分层架构（Lexer、Parser、AST）

## 📋 支持的 Markdown 特性

- ✅ 标题：`# H1`, `## H2`, `### H3` 等（1-6 级）
- ✅ 段落：普通文本段落
- ✅ 粗体：`**bold**` 或 `__bold__`
- ✅ 斜体：`*italic*` 或 `_italic_`
- ✅ 行内代码：`` `code` ``
- ✅ 代码块：`` ```language\ncode\n``` ``
- ✅ 无序列表：`- item` 或 `* item`
- ✅ 有序列表：`1. item`, `2. item` 等
- ✅ 链接：`[text](url)` 或 `[text](url "title")`
- ✅ 图片：`![alt](url)` 或 `![alt](url "title")`
- ✅ 引用：`> quote text`
- ✅ 水平线：`---` 或 `***`
- ✅ 表格：`| header |` 和 `|---|`（计划中）

## 🏗️ 项目结构

```
markdown_parser/
├── src/
│   ├── lib/
│   │   ├── ast/              # 抽象语法树定义
│   │   │   ├── ast.mbt       # AST 数据结构
│   │   │   └── moon.pkg.json
│   │   ├── lexer/            # 词法分析器
│   │   │   ├── lexer.mbtx    # MoonLex 词法规则定义
│   │   │   ├── lexer.mbt     # MoonLex 生成的代码（自动生成）
│   │   │   └── moon.pkg.json
│   │   └── parser/           # 语法分析器
│   │       ├── parser.mbty   # MoonYacc 语法定义
│   │       ├── parser.mbt    # MoonYacc 生成的代码（自动生成）
│   │       └── moon.pkg.json
│   ├── main/                 # 主程序
│   │   ├── main.mbt
│   │   └── moon.pkg.json
│   └── test/                 # 测试文件
│       ├── parser_test.mbt   # 解析器测试
│       └── moon.pkg.json
├── examples/                 # 示例代码
├── moon.mod.json             # MoonBit 项目配置
├── LICENSE                   # Apache-2.0 许可证
└── README.md                 # 本文档
```

## 🚀 快速开始

### 前置要求

- [MoonBit CLI](https://www.moonbitlang.com/download/) - 安装 MoonBit 工具链

### 安装

```bash
# 克隆仓库
git clone <repository-url>
cd markdown_parser

# 构建项目（会自动运行 MoonLex 和 MoonYacc）
moon build
```

### 基本使用

```moonbit

fn main {
  // 准备 Markdown 字符串
  let markdown = "# Hello World\n\nThis is **bold** text."
  
  // 第一步：词法分析
  let tokens = @lexer.tokenize(markdown)
  
  // 第二步：准备 token 读取函数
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
  
  // 第三步：语法分析
  try @parser.markdown_document(read_token, 0) catch {
    err => {
      println("解析错误：")
      println(err)
    }
  } noraise {
    result => {
      println("解析成功：")
      println(result)  // 输出 AST
    }
  }
}
```

### 运行示例

```bash
# 编译并运行（JavaScript 目标）
moon run --target js src/main

```

## 🧪 测试

项目包含全面的测试套件，覆盖各种 Markdown 解析场景。

### 运行测试

```bash
# 运行所有测试
moon test

# 更新测试快照（如果行为改变）
moon test --update

# 运行特定目标的测试
moon test --target wasm-gc
moon test --target js
```

### 测试覆盖

测试文件 `src/test/parser_test.mbt` 包含以下测试用例：

1. **标题测试**
   - 一级标题：`# Hello`
   - 多级标题支持

2. **段落测试**
   - 普通文本段落
   - 多段落支持

3. **格式化测试**
   - 粗体：`**bold**`
   - 斜体：`*italic*`

4. **代码测试**
   - 行内代码：`` `code` ``
   - 代码块：`` ```language\ncode\n``` ``

5. **列表测试**
   - 无序列表：`- Item 1`
   - 有序列表：`1. Item 1`

6. **链接测试**
   - 基本链接：`[text](url)`
   - 带标题的链接：`[text](url "title")`

## 🔧 技术细节

### 词法分析器（Lexer）

词法分析器使用 [MoonLex](https://github.com/moonbitlang/ulex) 生成，负责将 Markdown 字符串转换为 Token 流。

**技术实现：**
- 使用 `lexer.mbtx` 文件定义词法规则
- MoonLex 自动生成高效的 DFA 状态机
- 支持上下文相关的 token 识别
- 自动处理特殊字符和转义

**支持的 Token 类型：**

```moonbit
Token
  | EOF                      // 文件结束
  | HEADING(Int)            // 标题级别：1-6
  | TEXT(String)            // 文本内容
  | CODE_START             // `
  | CODE_BLOCK_START       // ```
  | STRONG_START           // **
  | EMPHASIS_START         // *
  | LINK_START             // [
  | LINK_END               // ]
  | IMAGE_START            // ![
  | PAREN_OPEN             // (
  | PAREN_CLOSE            // )
  | QUOTE                  // "
  | NEWLINE                // \n
  | LIST_ITEM              // - 或 *
  | ORDERED_LIST_ITEM      // 1. 2. 等
  | BLOCKQUOTE             // >
  | HORIZONTAL_RULE        // --- 或 ***
  | TABLE_SEPARATOR        // |
  | TABLE_ALIGN_LEFT       // :---
  | TABLE_ALIGN_CENTER     // :---:
  | TABLE_ALIGN_RIGHT      // ---:
```

### 语法分析器（Parser）

使用 [MoonYacc](https://github.com/moonbitlang/yacc) 生成的 LR 语法分析器。

**语法规则摘要：**

```
markdown_document → block_list

block → heading_block | paragraph_block | list_block | 
        code_block_block | blockquote_block | horizontal_rule_block

heading_block → HEADING inline_list NEWLINE

paragraph_block → inline_list NEWLINE

list_block → list NEWLINE

code_block_block → CODE_BLOCK_START code_block CODE_BLOCK_START

inline → text_inline | code_inline | strong_inline | 
         emphasis_inline | link_inline | image_inline

strong_inline → STRONG_START inline_list STRONG_START

emphasis_inline → EMPHASIS_START inline_list EMPHASIS_START

link_inline → LINK_START inline_list LINK_END PAREN_OPEN link_url PAREN_CLOSE
```

### 抽象语法树（AST）

解析器生成的 AST 使用以下数据结构：

```moonbit
// 文档节点
pub enum Node {
  Document(Array[Block])  // 文档根节点
  Heading(Heading)        // 标题
  Paragraph(Array[Inline]) // 段落
  List(List)              // 列表
  CodeBlock(CodeBlock)    // 代码块
  BlockQuote(Array[Block]) // 引用块
  HorizontalRule          // 水平线
  Table(Table)            // 表格
}

// 块级元素
pub enum Block {
  Heading(Heading)
  Paragraph(Array[Inline])
  List(List)
  CodeBlock(CodeBlock)
  BlockQuote(Array[Block])
  HorizontalRule
  Table(Table)
}

// 行内元素
pub enum Inline {
  Text(String)              // 普通文本
  Code(String)              // 行内代码
  Strong(Array[Inline])     // 粗体
  Emphasis(Array[Inline])   // 斜体
  Link(Link)                // 链接
  Image(Image)              // 图片
  LineBreak                 // 换行
}

// 标题结构
pub struct Heading {
  level : Int              // 1-6
  content : Array[Inline]  // 标题内容
}

// 列表结构
pub struct List {
  ordered : Bool           // 是否有序
  items : Array[ListItem] // 列表项
}

// 代码块结构
pub struct CodeBlock {
  language : String?      // 语言（可选）
  code : String          // 代码内容
}

// 链接结构
pub struct Link {
  text : Array[Inline]     // 链接文本
  url : String           // URL
  title : String?        // 标题（可选）
}

// 图片结构
pub struct Image {
  alt : String           // 替代文本
  url : String          // 图片 URL
  title : String?       // 标题（可选）
}
```

**AST 示例：**

Markdown: `# Hello **World**`

AST:
```
Document([
  Heading({
    level: 1,
    content: [
      Text("Hello "),
      Strong([Text("World")])
    ]
  })
])
```

## 📚 API 参考

### Lexer API

```moonbit
// 将 Markdown 字符串 tokenize
pub fn tokenize(input : String) -> Array[(@parser.Token, Int, Int)]
```

**参数：**
- `input`: 要解析的 Markdown 字符串

**返回值：**
- Token 数组，每个元素是 `(token, start_pos, end_pos)` 三元组

### Parser API

```moonbit
// 解析 Markdown 文档
pub fn markdown_document(
  read_token : () -> (Token, Int, Int),
  start_pos : Int
) -> @ast.Node raise ParseError
```

**参数：**
- `read_token`: 读取下一个 token 的函数
- `start_pos`: 起始位置（通常为 0）

**返回值：**
- 成功：`@ast.Node` - AST 根节点
- 失败：抛出 `ParseError`

### 使用示例

```moonbit

fn main {
  let markdown = "# Markdown Example\n\nThis is a **bold** text and this is *italic*.\n\n- Item 1\n- Item 2\n\n```python\nprint(\"Hello\")\n```\n\n[Link](https://example.com)"
  
  // 解析 Markdown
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
      println("Error: " + err.to_string())
      return
    }
  } noraise {
    result => {
      // 处理 AST
      match result {
        @ast.Document(blocks) => {
          for block in blocks {
            match block {
              @ast.Block::Heading(h) => {
                println("Heading level " + h.level.to_string())
              }
              @ast.Block::Paragraph(inlines) => {
                println("Paragraph with " + inlines.length().to_string() + " inlines")
              }
              _ => ()
            }
          }
        }
        _ => ()
      }
    }
  }
}
```

## 🤝 贡献

欢迎贡献！如果你发现 bug 或有改进建议，请：

1. Fork 本仓库
2. 创建你的特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交你的更改 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 开启一个 Pull Request

### 开发指南

1. **修改语法规则**：编辑 `src/lib/parser/parser.mbty`，然后运行 `moon build` 重新生成 parser
2. **修改词法规则**：编辑 `src/lib/lexer/lexer.mbtx`，MoonLex 会自动生成 `lexer.mbt` 文件
3. **添加测试**：在 `src/test/parser_test.mbt` 中添加测试用例
4. **重新构建**：`moon build`（会自动运行 MoonLex 和 MoonYacc）
5. **运行测试**：`moon test`
6. **格式化代码**：`moon fmt`
7. **更新接口**：`moon info`

**注意：** 
- `lexer.mbt` 和 `parser.mbt` 是自动生成的，不要手动编辑
- 修改 `lexer.mbtx` 或 `parser.mbty` 后，运行 `moon build` 会自动重新生成

## 🔮 未来计划

- [ ] 支持表格解析
- [ ] 支持任务列表（`- [ ]` 和 `- [x]`）
- [ ] 支持删除线（`~~text~~`）
- [ ] 支持脚注
- [ ] 支持 HTML 标签嵌入
- [ ] 支持数学公式（LaTeX）
- [ ] 错误恢复机制
- [ ] 更详细的错误信息
- [ ] 性能优化
- [ ] AST 到 HTML 的转换器

## 📄 许可证

本项目采用 Apache-2.0 许可证 - 查看 [LICENSE](LICENSE) 文件了解详情。

## 🙏 致谢

- [MoonBit](https://www.moonbitlang.com/) - 现代化的编程语言
- [MoonYacc](https://github.com/moonbitlang/yacc) - LR 语法分析器生成器
- [MoonLex](https://github.com/moonbitlang/ulex) - 词法分析器生成器

## 📞 联系方式

如有问题或建议，欢迎：
- 提交 Issue
- 发起 Discussion
- 提交 Pull Request

---

**Happy Parsing! 🎉**
