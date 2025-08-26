// Smartband minimalista - Versión 2
// Autor: ChatGPT

$fn = 100; // suaviza las curvas

// Dimensiones principales
largo = 55;
ancho = 25;
alto = 14;
pared = 2;

// Cuerpo principal ovalado
difference() {
    hull() {
        translate([0, ancho/2, 0]) cylinder(h=alto, r=ancho/2, center=true);
        translate([0, -ancho/2, 0]) cylinder(h=alto, r=ancho/2, center=true);
        translate([largo/2, 0, 0]) cylinder(h=alto, r=ancho/2, center=true);
        translate([-largo/2, 0, 0]) cylinder(h=alto, r=ancho/2, center=true);
    }

    // Hueco interno para electrónica
    translate([0,0,2])
        cube([largo-2*pared, ancho-2*pared, alto], center=true);

    // Ventana para pantalla OLED (rectángulo con bordes suaves)
    translate([0,0,alto/2])
        minkowski() {
            cube([22, 12, 3], center=true);
            sphere(r=2);
        }

    // Orificio inferior para sensor
    translate([0,0,-alto/2])
        cylinder(h=5, r=6, center=true);
}

// Marco biselado para pantalla
translate([0,0,alto/2 - 1])
    minkowski() {
        cube([24, 14, 2], center=true);
        sphere(r=1);
    }

// Aro protector del sensor
translate([0,0,-alto/2 - 0.5])
    cylinder(h=2, r=7, center=true);

// Enganches para correa tipo clip
translate([largo/2,0,0])
    cube([6, 16, 4], center=true);

translate([-largo/2,0,0])
    cube([6, 16, 4], center=true);
