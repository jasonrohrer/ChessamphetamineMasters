
sidesOn=1;

screenOn=1;

centerOn=1;

headerOn=1;

floorOn=1;

wallOn=1;

sideWall();

translate( [23,0,0 ])
    sideWall();

translate([23-.5,0,0])    
    innerBox();

color( "red" )
translate([23-.5,0,0])    
    headerBox();
    
translate( [23/2 - .5, 56, 50.5] )
    screen();


floor();

wall();

module sideWall() {
    if( sidesOn )
        rotate([0,-90,0])
            linear_extrude( height=1 )
                side();
}

module innerBox() {
    if( centerOn )
        rotate([0,-90,0])
        linear_extrude( height=23)
            inner();
}


module headerBox() {
    if( headerOn )
        rotate([0,-90,0])
        linear_extrude( height=23)
            header();
}

module screen() {
    if( screenOn )
    color( "green" )
    rotate( [-15,0,0] )
    intersection() {
        cube( [15,100,19], center=true );
        difference() {
            scale( [1, 0.5, 1.25 ] )
                sphere( 23, $fn=400 );
            translate( [0,10.5,0] )
                cube([80,40,80], center=true);
            }
        }
}

module floor() {
    if( floorOn )
        translate( [ -500, -550, -1.1] )
            cube( [1000,1000, 2] );
}


module wall() {
    if( wallOn )
        translate( [ -500, 70, -5] )
            cube( [1000,2, 200] );
}

module side() {
    import( file = "cabinet.dxf", layer="Side", $fn=200 );
}

module inner() {
    import( file = "cabinet.dxf", layer="Inner", $fn=200 );
}


module header() {
    import( file = "cabinet.dxf", layer="Header", $fn=200 );
}

