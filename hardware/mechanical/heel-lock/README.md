# Prendedor de calcanhar com cremalheira (heel lock)

Ideia em exploração — 21/12/2026. O CAD usa **medidas típicas de pé 42**
(provisórias) para estudar a forma; nada aqui está validado em impressão ou campo.

## Problema

No binding da Maldita, com o heel strap MBS F5 (concha atrás e dos lados do
calcanhar) e a main strap sobre o peito do pé, o pé **escorrega para trás**:
nada empurra o calcanhar para a frente. O heel strap só impede o movimento
lateral e a main strap empurra o pé para baixo.

## Solução proposta (ideia do Angelo)

1. **Palmilha** dentro do binding, com uma **cremalheira** embutida na parte
   traseira, correndo no sentido frente–trás.
2. **Prendedor de calcanhar** com uma **língua** que assenta na cremalheira e
   tem o **dente oposto** (macho) embaixo. Ajuste de posição em degraus, à mão.
3. Ao pisar e apertar o heel strap, o pé é empurrado para baixo e o dente na
   cremalheira trava o recuo; o heel strap cuida do lateral e do para frente.
   Ajuste de comprimento = aliviar o dente, mover o prendedor, re-engatar.

## Hipóteses a validar

- O engate dente × cremalheira é autotravante com o peso do piloto em cima
  (ângulo do dente ~60–75°).
- O conjunto aguenta o esforço de recuo com a main strap apertada.
- A língua de 1,5 mm aguenta a carga do calcanhar apoiada nas nervuras.
- O prendedor pode ser peça única impressa em TPU/ABS, preso por baixo do
  heel strap ou fixado na palmilha.

## CAD — v2 (medidas típicas de pé 42, provisórias)

Arquivos em `cad/`:

- `heel-lock.scad` — paramétrico; medidas no topo do arquivo
- `palmilha-42.stl` — palmilha com o recorte e a cremalheira rebaixada
- `prendedor-42.stl` — concha + língua + dente
- `montado-iso.png` — vista isométrica
- `montado-topo.png` — vista de topo (calcanhar à direita)
- `montado-lado-direito.png`, `montado-lado-esquerdo.png` — vistas laterais
- `montado-traseira.png` — vista de trás
- `explodido.png` — concha levantada mostrando a cremalheira

Decisões de forma desta versão:

- A cremalheira fica **rebaixada** num recorte da palmilha: as nervuras sobem
  de z = 1,3 até z = 2,5, ou seja, 1,5 mm abaixo da superfície (z = 4,0).
- O prendedor tem uma **língua/piso** que entra no recorte, assenta sobre as
  nervuras e fica com o topo em **z = 4,0**, nivelado com a palmilha. É a
  língua que faz a ligação com a cremalheira: o dente embaixo dela desce no
  vão entre nervuras.
- A concha fica **dentro do contorno da palmilha**: na posição nominal a
  traseira externa fica em y = 5 mm (5 mm de aba atrás dela) e o máximo do
  curso é y = 21 mm; nunca passa de y = 0.

Dimensões adotadas para pé 42 (comprimento do pé assumido 265 mm):

| Item | Valor |
|---|---|
| Palmilha | 280 × 104 mm, 4,0 mm de espessura; talão 90 mm de largura; piso do recorte em z = 1,3 |
| Cremalheira | faixa central de 24 mm; 4 nervuras em y = 11, 19, 27, 35 mm; passo 8 mm; topo em z = 2,5 (3,0 mm de largura); base em z = 1,3 (6,0 mm); vãos (vales) em y = 15, 23, 31 mm |
| Língua | disco do calcanhar de raio 36 mm + extensão de 26 mm de largura até yc + 56 mm; espessura 1,5 mm (z = 2,5..4,0) |
| Concha | raio interno 35 mm (largura interna 70 mm), parede 4,0 mm (raio externo 39), altura 34 mm acima da superfície (topo em z = 38) |
| Posição nominal | centro em y = 44 mm; parede interna traseira em y = 9 mm; ponta do pé em y = 274 mm (6 mm até a ponta da palmilha) |
| Dente | embaixo da língua, centro em y = yc − 29; largura em X 23,4 mm; trapézio 3,6 mm em z = 2,5 × 1,2 mm em z = 1,3; centro em y = 15 mm no nominal (vale entre nervuras 11 e 19) |
| Ajuste | passo de 8 mm: yc = 44 / 52 / 60 → dente em y = 15 / 23 / 31; 16 mm de curso para pé menor |

Conferências medidas no STL (21/12/2026):

- `palmilha-42.stl`: bbox 104,0 × 279,8 × 4,0 mm, volume 80,18 cm³, uma casca,
  watertight;
- `prendedor-42.stl`: bbox 78,0 × 94,8 × 36,7 mm (x ±39, y 5,2..100,0,
  z 1,3..38,0), volume 25,92 cm³, uma casca, watertight;
- montado nominal: volume 106,10 cm³ = soma das peças (sem interseção);
- raios verticais no montado: topo da língua em z = 4,0 mm (nivelado com a
  palmilha), topo das nervuras em z = 2,5 mm, piso do recorte em z = 1,3 mm.

Massa maciça em ABS (1,04 g/cm³): ~110 g no conjunto; com preenchimento menor.

## Pontos em aberto (decidir antes do CAD de produção)

- Cremalheira na **palmilha** sobre a base do binding, ou peça que substitui
  a base?
- O prendedor fica **no pé** (sai junto) ou **no skate** (posiciona o dente e
  enfia o pé)?
- Onde exatamente escorrega: binding dianteiro, traseiro ou os dois?
- Calçado usado: número 42; forma do salto (reto ou com salto), altura do
  calcanhar, espessura da sola.
- O recorte é varrido para o ajuste: na posição nominal sobram 16 mm de
  recorte exposto à frente da língua (y = 100..116 mm, piso em z = 1,3).

## Medidas a tomar (com o calçado)

- Comprimento do pé (calcanhar → dedão) e largura do calcanhar.
- Distância disponível atrás do calcanhar dentro do binding.
- Espessura da sola e geometria do salto.
- Curso útil da cremalheira.

## Estrutura

```
heel-lock/
├── README.md   # esta nota
└── cad/        # OpenSCAD, STLs da v2 e renders
```
