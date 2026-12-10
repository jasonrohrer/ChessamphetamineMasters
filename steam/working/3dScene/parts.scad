
whiteOn=1;
redOn=1;

rotate([90,0,0])
    chessBoard();

module chessBoard() {
    for(y=[0:1:8]) {
        for(x=[0:1:8]) {
           
            translate([x*10,y*10,0]) {
                if( ( x + y ) % 2 == 0 ) {
                    redSquare();
                }
                else {
                    whiteSquare();
                }
            }
       }
   }
}

module whiteSquare() {
    if( whiteOn )
        color( "white" )
            boardSquare();
}

module redSquare() {
    if( redOn )
        color( "red" )
            boardSquare();
}
module boardSquare() {
    linear_extrude( height = 1 )
        square([10,10], center=true);
}
       