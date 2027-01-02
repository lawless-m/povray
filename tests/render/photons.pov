// Photons from lights that fade with the distance.

//options: +W320 +H240 +WT1
//test: inverse-square
//render: Declare=Smoke=0 Declare=True_Inverse=0
//render: Declare=Smoke=0 Declare=True_Inverse=1
//allow: 0 2
//test: inverse-square-media
//render: +W120 +H90 Declare=Smoke=1 Declare=True_Inverse=0
//render: +W120 +H90 Declare=Smoke=1 Declare=True_Inverse=1
//allow: 0 2

#version 3.8;
global_settings {
    assumed_gamma 1
    photons { count #if (Smoke) 2000 media 20 #else 20000 #end }
}

camera { location <0, 6, -8> look_at 0 angle 40 }

// A light of brightness B with fade_distance 0 fades as B/d^2, and any other as 2*B/(1+(d/fade_distance)^2).
// With a tiny fade_distance F the latter is 2*B*F^2/d^2.
#declare F = 0.01;
light_source {
    <0, 10, 0>
    #if (True_Inverse) rgb 50 fade_distance 0 #else rgb 50/(2*F*F) fade_distance F #end
    fade_power 2
    photons { refraction on reflection on }
}

plane { y, 0 pigment { rgb 0.8 } }

sphere {
    1.5*y, 1
    pigment { rgbt 1 }
    interior { ior 1.5 }
    photons { target refraction on reflection on }
}

#if (Smoke)
    box {
        <-3, 0.01, -3>, <3, 4, 3>
        hollow
        pigment { rgbt 1 }
        interior { media { scattering { 1, 0.05 } intervals 1 samples 10 } }
        photons { pass_through }
    }
#end
