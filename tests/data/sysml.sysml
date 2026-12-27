// 14 lines 7 code 5 comments 2 blanks
package Vehicle {
    // A component with an unrestricted name
    part def 'Wheel // rim' {
        attribute label : String = "/* front";
    }

    //* This note can span
        more than one line. */
    part wheel : 'Wheel // rim';

    /* The spare wheel. */
    part spare : 'Wheel // rim';
}
