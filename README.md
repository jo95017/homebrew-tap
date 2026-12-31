# Homebrew tap

Apps by [jo95017](https://github.com/jo95017), for installing with [Homebrew](https://brew.sh).

## TypstCot

[TypstCot](https://github.com/jo95017/TypstCot) is an unofficial fork of the plain-text editor [CotEditor](https://coteditor.com) that adds support for Typst. It needs macOS 26 or later.

```
brew install --cask jo95017/tap/typstcot
```

It can be installed alongside CotEditor. The cask doesn't install the `cot` command-line tool, as that would clash with CotEditor's.

`Casks/typstcot.rb` is updated automatically when a TypstCot release is published. Please report problems with the app or the cask [to TypstCot](https://github.com/jo95017/TypstCot/issues), not to CotEditor or Homebrew.
