
whiteOn=0;
redOn=0;
pawnOn=0;
wallOn=0;
queenOn=1;
scene();


module scene() {
    chessBoard();
    wall();
    
    translate( [70,40,1])
        pawn();
    
    translate( [70,40,1])
    queen();
}


module chessBoard() {
    for(y=[0:1:14]) {
        for(x=[0:1:14]) {
           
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

module wall() {
    if( wallOn )
        translate([-5,5,0] )
            cube( [150, 10, 150] );
}

module pawn() {
    if( pawnOn )
        rotate_extrude(angle = 360, convexity = 2, $fn=200)
            pawnOutline();
}

module queen() {
    if( queenOn )
        rotate([90,0,0])
        linear_extrude( height=0.05, convexity=20)
            queenOutline();
}



module pawnOutline() {
    import( file = "pawnOutline.dxf", layer="Outline", $fn=200 );
}

module queenOutline() {
    import( file = "pawnOutline.dxf", layer="QueenOutlineFull", $fn=200 );
}