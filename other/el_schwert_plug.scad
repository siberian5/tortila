


translate([0, 0, 220])
Cap();

Plug(220, 0);

Bottom();



module Bottom() {
  dz = 50;
  thkns = 3;
  
  translate([0, 0, -dz])

  difference() {
    Plug(dz, 4);
  
    translate([107, -20, -1])
    cube([ thkns, 40, dz+1  ]);    
  
    translate([-1, -20, -1])
    cube([ 58.5, 40, dz+1  ]);    
    
    translate([167.5, -20, -1])
    cube([ thkns, 40, dz+1  ]);    
    
    translate([227.5, -20, -1])
    cube([ thkns, 40, dz+1  ]);    

    translate([290, -20, -1])
    cube([ 30, 40, dz+1  ]);    
  }
    
    
}



module Cap() {

  len=310;
  bigDia = 1100;
  
  
  intersection() {
  
    translate([-1, 0, 0])
    rotate([0, 90, 0])
    cylinder(h=len, d = 30);
    
    Plug(30, 0);
    
    translate([len/2, 0, 30-bigDia/2])
    rotate([90, 0, 0])
    cylinder(h=bigDia*5, d = bigDia, center=true);
    }

}




module Plug(height, zip) {

  stdOffset = 20;
  
  m1 = 7.5;
  m2 = 13.3;
  m3 = 18.5;
  m4 = 22.6;
  m5 = 25.4;
  m6 = 27.2;
  m7 = 29;
  m8 = 29.5;
  m9 = 29.7;
  m10 = 29.5;
  m11 = 29.5;
  m12 = 29;
  m13 = 26.6;
  m14 = 19.8;
  m14a = 16;
  m15 = 11;

  hull(){

  translate([0, -(3-zip)/2, 0])
  cube([ 1, 3-zip, height  ]);    
  
  translate([1 * stdOffset, -m1/2 +zip/2, 0])
  cube([ 1, m1-zip, height  ]);    

  translate([2 * stdOffset, -m2/2 +zip/2, 0])
  cube([ 1, m2-zip, height  ]);    

  translate([3 * stdOffset, -m3/2 +zip/2, 0])
  cube([ 1, m3-zip, height  ]);    
      
  translate([4 * stdOffset, -m4/2 +zip/2, 0])
  cube([ 1, m4-zip, height  ]);    
  
  translate([5 * stdOffset, -m5/2 +zip/2, 0])
  cube([ 1, m5-zip, height  ]);    
  
  translate([6 * stdOffset, -m6/2 +zip/2, 0])
  cube([ 1, m6-zip, height  ]);    
  
  translate([7 * stdOffset, -m7/2 +zip/2, 0])
  cube([ 1, m7-zip, height  ]);    
  
  translate([8 * stdOffset, -m8/2 +zip/2, 0])
  cube([ 1, m8-zip, height  ]);    
  
  translate([9 * stdOffset, -m9/2 +zip/2, 0])
  cube([ 1, m9-zip, height  ]);    
  
  translate([10 * stdOffset, -m10/2 +zip/2, 0])
  cube([ 1, m10-zip, height  ]);    
  
  translate([11 * stdOffset, -m11/2 +zip/2, 0])
  cube([ 1, m11-zip, height  ]);    
  
  translate([12 * stdOffset, -m12/2 +zip/2, 0])
  cube([ 1, m12-zip, height  ]);    
  
  translate([13 * stdOffset, -m13/2 +zip/2, 0])
  cube([ 1, m13-zip, height  ]);    
  
  translate([14 * stdOffset, -m14/2 +zip/2, 0])
  cube([ 1, m14-zip, height  ]);    
  
  translate([14.5 * stdOffset, -m14a/2 +zip/2, 0])
  cube([ 1, m14a-zip, height  ]);    
  
  translate([15 * stdOffset, 0, 0])
  cylinder(h=height, d = (m15-zip));

  } 
  
}



