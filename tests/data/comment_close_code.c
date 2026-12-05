int before;
/* multi-line comment opener
   middle of the comment
*/ int after_close;
/* unterminated opener
*/
int plain;
/* whole line comment */
void f() {
/* opens here
   closes below */ g();
}
// 13 lines 6 code 7 comments 0 blanks
