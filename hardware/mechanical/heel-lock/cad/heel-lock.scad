// Heel lock — palmilha com cremalheira + prendedor de calcanhar
// Maldita — v1 (21/12/2026)
//
// - Cremalheira rebaixada numa faixa no centro da parte traseira: o topo das
//   nervuras fica na MESMA altura da superfície da palmilha (z=PLATE_T). O que
//   a forma é o vão entre nervuras, que desce R_H abaixo da superfície.
// - O prendedor é só a concha (parede em arco) + o dente: assenta em cima da
//   palmilha, nivelado com a superfície, e o dente desce no vão da cremalheira.
// - A concha fica encostada na traseira da palmilha (sem projetar para fora).
//
// Medidas TÍPICAS de pé 42 (265 mm), provisórias: substituir pelas medições
// reais do Angelo antes de imprimir. Todas as cotas em mm.
//
// Eixos: X largura, Y comprimento (calcanhar em y=0, ponta em y=280), Z altura.
// Uso: -D parte="montado" | "palmilha" | "prendedor"

parte = "montado";

// ---- Parâmetros provisórios (pé 42) ----
PLATE_T    = 4.0;   // espessura da palmilha
P          = 8.0;   // passo da cremalheira
R_H        = 1.5;   // profundidade do vão / altura da nervura (cai de z=PLATE_T)
RIB_TOP    = 3.0;   // largura do topo da nervura
RIB_BOT    = 6.0;   // largura da base da nervura
W_RACK     = 24.0;  // largura da faixa da cremalheira (no centro, em X)
N_RIBS     = 4;     // nervuras em y=3,11,19,27 -> vales em 7,15,23
Y_RACK0    = 3.0;   // centro da primeira nervura
CUP_Y      = 44.0;  // centro da concha nominal (traseira em y=5)
TRAVEL     = 16.0;  // curso de ajuste para pé menor (2 passos de 8 mm)
CUP_RI     = 35.0;  // raio interno da concha (largura interna 70)
CUP_WALL   = 4.0;   // espessura da parede da concha (externa em r=39)
CUP_H      = 34.0;  // altura da parede acima da superfície (topo em z=38)
TOOTH_BACK = 37.0;  // centro do dente atrás do centro da concha (r meio da parede)
TOOTH_WX   = 23.4;  // largura do dente em X (0,3 mm de folga p/ lado na faixa)
TOOTH_TOP  = 3.6;   // largura do dente em Y no topo (z=PLATE_T)
TOOTH_TIP  = 1.2;   // largura do dente em Y na ponta (z=PLATE_T-R_H)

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

module palmilha() {
  z_rack = PLATE_T - R_H;
  y0 = Y_RACK0 - RIB_BOT / 2;
  y1 = Y_RACK0 + (N_RIBS - 1) * P + RIB_BOT / 2;
  // o contorno da palmilha é um círculo no talão; a faixa e a primeira
  // nervura encostam em y=0, então tudo é recortado pelo contorno.
  intersection() {
    union() {
      difference() {
        linear_extrude(PLATE_T) contorno_palmilha();
        // faixa rebaixada: piso em z_rack; a faixa é preenchida pelas nervuras
        // exceto nos vãos entre elas
        translate([-W_RACK / 2, y0, z_rack])
          cube([W_RACK, y1 - y0, R_H + 0.5]);
      }
      // nervuras: topo em z = PLATE_T (mesma altura da superfície da palmilha)
      for (i = [0 : N_RIBS - 1]) {
        y = Y_RACK0 + i * P;
        extrudar_em_x(W_RACK)
          polygon([
            [y - RIB_BOT / 2, z_rack - 0.5],
            [y + RIB_BOT / 2, z_rack - 0.5],
            [y + RIB_BOT / 2, z_rack],
            [y + RIB_TOP / 2, PLATE_T],
            [y - RIB_TOP / 2, PLATE_T],
            [y - RIB_BOT / 2, z_rack]
          ]);
      }
    }
    linear_extrude(PLATE_T) contorno_palmilha();
  }
}

// ---- Prendedor de calcanhar ----
module dente(y) {
  // Trapézio complementar ao vão entre nervuras (folga 0,7 no topo e 0,4 na
  // ponta por lado), de z=PLATE_T-R_H até z=PLATE_T.
  z_bot = PLATE_T - R_H;
  extrudar_em_x(TOOTH_WX)
    polygon([
      [y - TOOTH_TOP / 2, PLATE_T],
      [y + TOOTH_TOP / 2, PLATE_T],
      [y + TOOTH_TIP / 2, z_bot],
      [y - TOOTH_TIP / 2, z_bot]
    ]);
}

module prendedor(yc = CUP_Y) {
  union() {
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
    dente(yc - TOOTH_BACK);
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
