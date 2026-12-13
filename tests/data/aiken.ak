// 16 lines 10 code 4 comments 2 blanks

//// A module comment.

/// A doc comment.
pub fn main() {
  // A line comment.
  let a = "a // string, not a comment"
  let b = #"666f6f" // a hex byte string
  let c = @"a text string with a \" quote // and no comment"
  let d = @"a text string
// that spans lines
and ends here" // a comment after it
  let e = #[0x66, 0x6f, 0x6f]
  a == b
}
