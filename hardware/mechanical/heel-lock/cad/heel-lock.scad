// Heel lock — palmilha com cremalheira + prendedor de calcanhar
// Maldita — v3 (21/12/2026): concha ortopédica
//
// - Cremalheira rebaixada numa faixa central na parte traseira; o prendedor
//   tem uma língua que assenta sobre as nervuras (topo em z=4,0, nivelado) e
//   leva o dente embaixo para engatar nos vãos.
// - A concha passa a ser uma parede elíptica com altura variável (mais alta
//   atrás, descendo para os lados até as pontas), borda flared e com chanfro:
//   formato de copo de calcanhar ortopédico.
//   Base: elipse interna 70 × 72 mm; parede 4,0 mm; altura 20 mm atrás,
//   13 mm nos lados, 7 mm nas pontas; abertura em arco de ±105°.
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
CUP_Y      = 45.0;  // centro da concha nominal (parede externa traseira y=5)
TRAVEL     = 16.0;  // curso de ajuste para pé menor (2 passos de 8 mm)
CUP_RI     = 35.0;  // semi-eixo X interno (largura interna 70)
CUP_AY     = 36.0;  // semi-eixo Y interno (comprimento da concha 72)
CUP_WALL   = 4.0;   // espessura da parede da concha
CUP_FLARE  = 2.0;   // abertura (flare) da parede no topo
CUP_BEVEL  = 0.8;   // chanfro do aro superior
CUP_H_REAR = 20.0;  // altura da parede atrás (sobre a superfície)
CUP_H_SIDE = 13.0;  // altura nos lados (theta = 90°)
CUP_H_END  = 7.0;   // altura nas pontas (theta = ±CUP_TMAX)
CUP_TMAX   = 105.0; // meio arco (graus) a partir de trás; ±105 abre a frente
CUP_NSEG   = 40;    // segmentos no arco
TOOTH_OFF  = 30.0;  // centro do dente atrás do centro da concha (yc-30)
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
    translate([0, CUP_Y])           circle(r = r);
    translate([0, CUP_Y + TRAVEL])  circle(r = r);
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

// Altura do aro da concha em função do ângulo theta (0 = atrás).
function cup_theta(i) = -CUP_TMAX + i * (2 * CUP_TMAX) / CUP_NSEG;

function cup_h(t) =
  let (a = abs(t))
    a <= 90
      ? CUP_H_SIDE + (CUP_H_REAR - CUP_H_SIDE) * pow(cos(a), 2)
      : CUP_H_SIDE + (CUP_H_END - CUP_H_SIDE) * ((a - 90) / (CUP_TMAX - 90));

// Perfil da seção da parede: [semi-eixo X, semi-eixo Y, altura sobre z=PLATE_T].
// Anéis: 0 base interna, 1 base externa, 2 externa acima, 3 topo externo,
// 4 topo interno, 5 interna acima.
function cup_prof(k, t) =
  let (h = cup_h(t))
    k == 0 ? [CUP_RI, CUP_AY, 0] :
    k == 1 ? [CUP_RI + CUP_WALL, CUP_AY + CUP_WALL, 0] :
    k == 2 ? [CUP_RI + CUP_WALL + CUP_FLARE,
              CUP_AY + CUP_WALL + CUP_FLARE, h - 1] :
    k == 3 ? [CUP_RI + CUP_WALL + CUP_FLARE - CUP_BEVEL,
              CUP_AY + CUP_WALL + CUP_FLARE - CUP_BEVEL, h] :
    k == 4 ? [CUP_RI + CUP_FLARE, CUP_AY + CUP_FLARE, h] :
             [CUP_RI + CUP_FLARE / 2, CUP_AY + CUP_FLARE / 2, h - 1];

function cup_point(k, i, yc) =
  let (t = cup_theta(i), p = cup_prof(k, t))
    [p[0] * sin(t), yc - p[1] * cos(t), PLATE_T + p[2]];

// Parede elíptica de altura variável: malha fechada (polyhedron) em 6 anéis.
module cup_wall(yc = CUP_Y) {
  M = CUP_NSEG + 1;
  e = CUP_NSEG;
  pts = [for (k = [0:5]) for (i = [0:CUP_NSEG]) cup_point(k, i, yc)];
  faces = concat(
    [for (k = [0:5]) for (i = [0:CUP_NSEG - 1])
      let (k2 = k == 5 ? 0 : k + 1)
        each [
          [k * M + i, k * M + i + 1, k2 * M + i + 1],
          [k * M + i, k2 * M + i + 1, k2 * M + i]
        ]
    ],
    [ // tampa do lado theta = -TMAX
      [0, M, 2 * M], [0, 2 * M, 3 * M], [0, 3 * M, 4 * M], [0, 4 * M, 5 * M],
      // tampa do lado theta = +TMAX (sentido invertido)
      [e, 2 * M + e, M + e], [e, 3 * M + e, 2 * M + e],
      [e, 4 * M + e, 3 * M + e], [e, 5 * M + e, 4 * M + e]
    ]
  );
  polyhedron(points = pts, faces = faces, convexity = 6);
}

module prendedor(yc = CUP_Y) {
  z_rib = Z_FLOOR + R_H;
  union() {
    // língua: piso do calcanhar + extensão; topo em z = PLATE_T (nivelado)
    translate([0, 0, z_rib])
      linear_extrude(TONGUE_T) contorno_lingua(yc);
    // dente embaixo da língua, a yc - TOOTH_OFF
    dente(yc - TOOTH_OFF);
    // concha ortopédica (base em z = PLATE_T)
    cup_wall(yc);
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
