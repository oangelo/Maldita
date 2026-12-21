// Heel lock — palmilha com cremalheira + prendedor de calcanhar
// Maldita — v0 exploratória (21/12/2026)
//
// Medidas TÍPICAS de pé 42 (265 mm), provisórias: substituir pelas medições
// reais do Angelo antes de imprimir. Todas as cotas em mm.
//
// Eixos: X largura, Y comprimento (calcanhar em y=0, ponta em y=280), Z altura.
// Uso: -D parte="montado" | "palmilha" | "prendedor"

parte = "montado";

// ---- Parâmetros provisórios (pé 42) ----
PLATE_T   = 3.0;   // espessura da palmilha
P         = 8.0;   // passo da cremalheira
R_H       = 2.0;   // altura do dente da cremalheira
RIB_TOP   = 2.4;   // largura do topo da nervura
RIB_BOT   = 6.0;   // largura da base da nervura
W_RACK    = 24.0;  // largura da faixa da cremalheira
N_RIBS    = 14;    // nervuras de y=26 a y=130
Y_RACK0   = 26.0;  // centro da primeira nervura
CUP_Y     = 50.0;  // centro da concha (nominal); passo de ajuste = P
CUP_RI    = 38.0;  // raio interno da concha (largura interna 76)
CUP_WALL  = 4.0;   // espessura da parede da concha
CUP_H     = 34.0;  // altura da parede acima do piso (topo em z=42)
FLOOR_T   = 3.0;   // espessura do piso do prendedor
TOOTH_OFF = 44.0;  // centro do dente à frente do centro da concha

// ---- Palmilha ----
module contorno_palmilha() {
  hull() {
    translate([0, 44])  circle(r = 44);  // talão: y 0..88, largura 88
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

module palmilha() {
  linear_extrude(PLATE_T) contorno_palmilha();
  for (i = [0 : N_RIBS - 1]) {
    y = Y_RACK0 + i * P;
    extrudar_em_x(W_RACK)
      polygon([
        [y - RIB_BOT / 2, PLATE_T - 0.5],
        [y + RIB_BOT / 2, PLATE_T - 0.5],
        [y + RIB_BOT / 2, PLATE_T + 0.0],
        [y + RIB_TOP / 2, PLATE_T + R_H],
        [y - RIB_TOP / 2, PLATE_T + R_H],
        [y - RIB_BOT / 2, PLATE_T + 0.0]
      ]);
  }
}

// ---- Prendedor de calcanhar ----
module contorno_piso(yc) {
  hull() {
    translate([0, yc]) circle(r = CUP_RI + 1);       // 1 mm dentro da parede
    translate([-13, yc + 52]) square([26, 4]);       // lingueta até yc+56
  }
}

module dente(y) {
  // Trapézio complementar ao vão entre nervuras, folga 0,3 mm por lado.
  // Sobe a z=5,5 para fundir com o piso (z=5..8).
  extrudar_em_x(W_RACK)
    polygon([
      [y - 2.5, PLATE_T + R_H + 0.5],
      [y + 2.5, PLATE_T + R_H + 0.5],
      [y + 2.5, PLATE_T + R_H + 0.0],
      [y + 0.7, PLATE_T + 0.0],
      [y - 0.7, PLATE_T + 0.0],
      [y - 2.5, PLATE_T + R_H + 0.0]
    ]);
}

module prendedor(yc = CUP_Y) {
  z0 = PLATE_T + R_H;                 // fundo do piso (z=5)
  union() {
    translate([0, 0, z0])
      linear_extrude(FLOOR_T) contorno_piso(yc);
    dente(yc + TOOTH_OFF);
    // parede em arco (fundo e laterais até y = yc+10)
    intersection() {
      difference() {
        translate([0, yc, z0])
          cylinder(r = CUP_RI + CUP_WALL, h = FLOOR_T + CUP_H);
        translate([0, yc, z0 - 0.01])
          cylinder(r = CUP_RI, h = FLOOR_T + CUP_H + 0.02);
      }
      translate([-60, yc - 60, z0 - 1]) cube([120, 70, FLOOR_T + CUP_H + 2]);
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
