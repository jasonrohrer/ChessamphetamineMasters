
whiteOn=1;
redOn=1;
pawnOn=1;
wallOn=1;

scene();


module scene() {
    chessBoard();
    wall();
    
    translate( [70,40])
        pawn();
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


module pawnOutline() {
    import( file = "pawnOutline.dxf", layer="Outline", $fn=200 );
}