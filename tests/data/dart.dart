// 14 lines 5 code 7 comments 2 blanks
// Dart block comments may be nested.

/* outer
   /* inner */
   still inside the outer comment
*/
void main() {
  var greeting = 'Hello /* not a comment */ World';
  print(greeting); // trailing comment

  /* simple block */
  print('done');
}
