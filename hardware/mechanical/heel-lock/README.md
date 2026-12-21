# Prendedor de calcanhar com cremalheira (heel lock)

Ideia em exploração — 21/12/2026. A v0 do CAD usa **medidas típicas de pé 42**
(provisórias) para estudar a forma; nada aqui está validado em impressão ou campo.

## Problema

No binding da Maldita, com o heel strap MBS F5 (concha atrás e dos lados do
calcanhar) e a main strap sobre o peito do pé, o pé **escorrega para trás**:
nada empurra o calcanhar para a frente. O heel strap só impede o movimento
lateral e a main strap empurra o pé para baixo.

## Solução proposta (ideia do Angelo)

1. **Palmilha** dentro do binding, com uma **cremalheira** embutida na parte
   traseira, correndo no sentido frente–trás.
2. **Prendedor de calcanhar** com o **dente oposto** (macho) que engata na
   cremalheira. Ajuste de posição em degraus, à mão.
3. Ao pisar e apertar o heel strap, o pé é empurrado para baixo e o dente na
   cremalheira trava o recuo; o heel strap cuida do lateral e do para frente.
   Ajuste de comprimento = aliviar o dente, mover o prendedor, re-engatar.

## Hipóteses a validar

- O engate dente × cremalheira é autotravante com o peso do piloto em cima
  (ângulo do dente ~60–75°).
- O conjunto aguenta o esforço de recuo com a main strap apertada.
- O prendedor pode ser peça única impressa em TPU/ABS, preso por baixo do
  heel strap ou fixado na palmilha.

## CAD inicial — v0 (medidas típicas de pé 42, provisórias)

Arquivos em `cad/`:

- `heel-lock.scad` — paramétrico; medidas no topo do arquivo
- `palmilha-42.stl` — palmilha com cremalheira (peça de baixo)
- `prendedor-42.stl` — concha + lingueta + dente (peça de cima)
- `montado-iso.png`, `montado-topo.png` — montagem nominal (calcanhar embaixo)

Dimensões adotadas para pé 42 (comprimento do pé assumido 265 mm):

| Item | Valor |
|---|---|
| Palmilha | 280 × 104 mm, 3,0 mm de espessura; talão 88 mm de largura |
| Cremalheira | 14 nervuras, passo 8 mm, altura 2,0 mm, largura 24 mm; topo 2,4 mm e base 6,0 mm; y = 26..130 |
| Concha | raio interno 38 mm (largura interna 76 mm), parede 4,0 mm, altura 34 mm acima do piso; piso 3,0 mm |
| Posição nominal | centro da concha em y = 50 mm; parede interna traseira em y = 12 mm; ponta do pé em y = 277 mm |
| Dente | complementar ao vão entre nervuras, folga 0,3 mm por lado; centro em y = 94 mm (yc + 44) |
| Ajuste | passo de 8 mm (CUP_Y = 42 / 50 / 58 → faixa de 16 mm, aproximadamente tamanhos 40–42) |

Conferências medidas no STL (21/12/2026):

- `palmilha-42.stl`: bbox 104,0 × 279,6 × 5,0 mm, volume 74,50 cm³, uma casca,
  watertight;
- `prendedor-42.stl`: bbox 84,0 × 97,8 × 39,0 mm (z = 3..42), volume 37,74 cm³,
  uma casca, watertight;
- montado nominal: volume 112,24 cm³ (soma das peças, sem interseção — o dente
  encosta na base das nervuras com 0,3 mm de folga lateral por lado).

Massa maciça em ABS (1,04 g/cm³): ~117 g no conjunto; com preenchimento menor.

## Pontos em aberto (decidir antes do CAD de produção)

- Cremalheira na **palmilha** sobre a base do binding, ou peça que substitui
  a base?
- O prendedor fica **no pé** (sai junto) ou **no skate** (posiciona o dente e
  enfia o pé)?
- Onde exatamente escorrega: binding dianteiro, traseiro ou os dois?
- Calçado usado: número 42; forma do salto (reto ou com salto), altura do
  calcanhar, espessura da sola.

## Medidas a tomar (com o calçado)

- Comprimento do pé (calcanhar → dedão) e largura do calcanhar.
- Distância disponível atrás do calcanhar dentro do binding.
- Espessura da sola e geometria do salto.
- Curso útil da cremalheira (estimado ~80–120 mm).

## Estrutura

```
heel-lock/
├── README.md   # esta nota
└── cad/        # OpenSCAD, STLs da v0 e renders
```
