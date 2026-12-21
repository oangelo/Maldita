// Heel lock — palmilha com cremalheira + prendedor de calcanhar
// Maldita — v2 (21/12/2026)
//
// - Cremalheira rebaixada numa faixa central na parte traseira: as nervuras
//   sobem do piso do recorte (z=1,3) até z=2,5, abaixo da superfície da
//   palmilha (z=4,0).
// - O prendedor tem uma LÍNGUA (piso do calcanhar + extensão para frente) que
//   entra no recorte, assenta sobre as nervuras e fica com o topo em z=4,0
//   (nivelado com a palmilha). Um dente na parte de baixo da língua desce no
//   vão entre as nervuras: é o lado oposto da cremalheira.
// - A concha fica dentro do contorno da palmilha (traseira em y=5 no nominal).
//
// Medidas TÍPICAS de pé 42 (265 mm), provisórias: substituir pelas medições
// reais do Angelo antes de imprimir. Todas as cotas em mm.
//
// Eixos: X largura, Y comprimento (calcanhar em y=0, ponta em y=280), Z altura.
// Uso: -D parte="montado" | "palmilha" | "prendedor"

parte = "montado";

// ---- Parâmetros provisórios (pé 42) ----
PLATE_T    = 4.0;   // espessura da palmilha (topo em z=4,0)
Z_FLOOR    = 1.3;   // piso do recorte rebaixado (sobrou 1,3 mm de palmilha)
R_H        = 1.2;   // altura da nervura acima do piso do recorte
TONGUE_T   = 1.5;   // espessura da língua do prendedor (topo em z=4,0)
P          = 8.0;   // passo da cremalheira
RIB_TOP    = 3.0;   // largura do topo da nervura
RIB_BOT    = 6.0;   // largura da base da nervura
W_RACK     = 24.0;  // largura da faixa da cremalheira
N_RIBS     = 4;     // nervuras em y=11,19,27,35 -> vales em 15,23,31
Y_RACK0    = 11.0;  // centro da primeira nervura
CUP_Y      = 44.0;  // centro da concha nominal (traseira em y=5)
TRAVEL     = 16.0;  // curso de ajuste para pé menor (2 passos de 8 mm)
CUP_RI     = 35.0;  // raio interno da concha (largura interna 70)
CUP_WALL   = 4.0;   // espessura da parede da concha (externa em r=39)
CUP_H      = 34.0;  // altura da parede acima da superfície (topo em z=38)
TOOTH_OFF  = 29.0;  // centro do dente atrás do centro da concha (yc-29)
TOOTH_WX   = 23.4;  // largura do dente em X (0,3 mm de folga p/ lado)
TOOTH_TOP  = 3.6;   // largura do dente em Y em z=Z_RIB_TOP
TOOTH_TIP  = 1.2;   // largura do dente em Y em z=Z_FLOOR
GAP        = 0.3;   // folga do recorte em volta da língua (por lado)

// ---- Palmilha ----
module contorno_palmilha() {
  hull() {
    translate([0, 45])  circle(r = 45);  // talão: y 0..90, largura 90
    translate([0, 200]) circle(r = 52);  // planta: largura 104
    translate([0, 250]) circle(r = 30);  // ponta: y até 280
  }
}

// Prisma com seção no plano YZ (polígono 2D em Y,Z) e largura em X.
module extrudar_em_x(largura) {
  multmatrix([[0, 0, 1, 0], [1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
    translate([0, 0, -largura / 2])
      linear_extrude(height = largura) children();
}

// Contorno da língua em uma posição yc: disco do calcanhar + extensão.
module contorno_lingua(yc) {
  hull() {
    translate([0, yc]) circle(r = CUP_RI + 1);   // 1 mm sob a parede
    translate([-13, yc + 52]) square([26, 4]);   // lingueta até yc+56
  }
}

// Recorte varrido para a língua em todo o curso de ajuste (folga GAP).
module contorno_recorte() {
  r = CUP_RI + 1 + GAP;
  w = 26 + 2 * GAP;
  hull() {
    translate([0, CUP_Y])          circle(r = r);
    translate([0, CUP_Y + TRAVEL]) circle(r = r);
    translate([-w / 2, CUP_Y + 52]) square([w, TRAVEL + 4 + GAP]);
  }
}

module palmilha() {
  z_rib = Z_FLOOR + R_H;
  y0 = Y_RACK0 - RIB_BOT / 2;
  y1 = Y_RACK0 + (N_RIBS - 1) * P + RIB_BOT / 2;
  difference() {
    linear_extrude(PLATE_T) contorno_palmilha();
    translate([0, 0, Z_FLOOR])
      linear_extrude(PLATE_T - Z_FLOOR + 0.5) contorno_recorte();
  }
  // nervuras dentro do recorte: base em Z_FLOOR, topo em z_rib (2,5)
  intersection() {
    union() {
      for (i = [0 : N_RIBS - 1]) {
        y = Y_RACK0 + i * P;
        extrudar_em_x(W_RACK)
          polygon([
            [y - RIB_BOT / 2, Z_FLOOR - 0.5],
            [y + RIB_BOT / 2, Z_FLOOR - 0.5],
            [y + RIB_BOT / 2, Z_FLOOR],
            [y + RIB_TOP / 2, z_rib],
            [y - RIB_TOP / 2, z_rib],
            [y - RIB_BOT / 2, Z_FLOOR]
          ]);
      }
    }
    linear_extrude(PLATE_T) contorno_palmilha();
  }
}

// ---- Prendedor de calcanhar ----
module dente(y) {
  // Trapézio na parte de baixo da língua: topo (z=Z_FLOOR+R_H) com 3,6 mm,
  // ponta (z=Z_FLOOR) com 1,2 mm; sobe 0,5 mm para fundir com a língua.
  z_rib = Z_FLOOR + R_H;
  extrudar_em_x(TOOTH_WX)
    polygon([
      [y - TOOTH_TOP / 2, z_rib + 0.5],
      [y + TOOTH_TOP / 2, z_rib + 0.5],
      [y + TOOTH_TOP / 2, z_rib],
      [y + TOOTH_TIP / 2, Z_FLOOR],
      [y - TOOTH_TIP / 2, Z_FLOOR],
      [y - TOOTH_TOP / 2, z_rib]
    ]);
}

module prendedor(yc = CUP_Y) {
  z_rib = Z_FLOOR + R_H;
  union() {
    // língua: piso do calcanhar + extensão; topo em z = PLATE_T (nivelado)
    translate([0, 0, z_rib])
      linear_extrude(TONGUE_T) contorno_lingua(yc);
    // dente embaixo da língua, a yc - TOOTH_OFF
    dente(yc - TOOTH_OFF);
    // parede em arco (fundo e laterais até y = yc+10), base em z=PLATE_T
    intersection() {
      difference() {
        translate([0, yc, PLATE_T])
          cylinder(r = CUP_RI + CUP_WALL, h = CUP_H);
        translate([0, yc, PLATE_T - 0.01])
          cylinder(r = CUP_RI, h = CUP_H + 0.02);
      }
      translate([-60, yc - 60, PLATE_T - 1]) cube([120, 70, CUP_H + 2]);
    }
  }
}

// ---- Cena ----
module cena() {
  if (parte == "palmilha") {
    palmilha();
  } else if (parte == "prendedor") {
    prendedor();
  } else {
    color([0.25, 0.55, 0.85]) palmilha();
    color([0.85, 0.45, 0.20]) prendedor();
  }
}
cena();
