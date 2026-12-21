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
2. **Prendedor de calcanhar** com o **dente oposto** (macho) que engata na
   cremalheira. Ajuste de posição em degraus, à mão.
3. Ao pisar e apertar o heel strap, o pé é empurrado para baixo e o dente na
   cremalheira trava o recuo; o heel strap cuida do lateral e do para frente.
   Ajuste de comprimento = aliviar o dente, mover o prendedor, re-engatar.

## Hipóteses a validar

- O engate dente × cremalheira é autotravante com o peso do piloto em cima
  (ângulo do dente ~60–75°).
- O conjunto aguenta o esforço de recuo com a main strap apertada.
- O vão de 1,5 mm entre nervuras sob o calcanhar não incomoda com o calçado.
- O prendedor pode ser peça única impressa em TPU/ABS, preso por baixo do
  heel strap ou fixado na palmilha.

## CAD — v1 (medidas típicas de pé 42, provisórias)

Arquivos em `cad/`:

- `heel-lock.scad` — paramétrico; medidas no topo do arquivo
- `palmilha-42.stl` — palmilha com a cremalheira rebaixada
- `prendedor-42.stl` — concha (parede em arco) + dente
- `montado-iso.png` — vista isométrica
- `montado-topo.png` — vista de topo (calcanhar à direita)
- `montado-lado-direito.png`, `montado-lado-esquerdo.png` — vistas laterais
- `montado-traseira.png` — vista de trás
- `explodido.png` — concha levantada mostrando a cremalheira

Decisões de forma desta versão:

- A cremalheira fica **numa faixa central rebaixada** na parte traseira; o topo
  das nervuras está em **z = 4,0**, a mesma altura da superfície da palmilha.
  O que desce é o vão entre nervuras (piso em z = 2,5).
- O prendedor **não tem piso/lingueta** sob o pé: é só a concha + o dente. A
  concha assenta em cima da palmilha (base em z = 4,0, nivelada com a
  superfície) e o dente desce no vão da cremalheira.
- A concha fica **dentro do contorno da palmilha**: na posição nominal a
  traseira externa fica em y = 5 mm (5 mm de aba de palmilha atrás dela) e
  nunca passa de y = 0 no curso de ajuste.

Dimensões adotadas para pé 42 (comprimento do pé assumido 265 mm):

| Item | Valor |
|---|---|
| Palmilha | 280 × 104 mm, 4,0 mm de espessura; talão 90 mm de largura |
| Cremalheira | faixa central de 24 mm de largura; 4 nervuras em y = 3, 11, 19, 27 mm; passo 8 mm; topo em z = 4,0 (3,0 mm de largura); base em z = 2,5 (6,0 mm); vãos (vales) em y = 7, 15, 23 mm |
| Concha | raio interno 35 mm (largura interna 70 mm), parede 4,0 mm (raio externo 39), altura 34 mm acima da superfície (topo em z = 38) |
| Posição nominal | centro em y = 44 mm; parede interna traseira em y = 9 mm; ponta do pé em y = 274 mm (6 mm até a ponta da palmilha) |
| Dente | sob a parede traseira, centro em y = yc − 37; largura em X 23,4 mm; trapézio 3,6 mm no topo (z = 4,0) × 1,2 mm na ponta (z = 2,5); folga 0,7 mm por lado no topo e 0,4 mm na ponta |
| Ajuste | passo de 8 mm: yc = 44 / 52 / 60 → dente em y = 7 / 15 / 23; 16 mm de curso para pé menor |

Conferências medidas no STL (21/12/2026):

- `palmilha-42.stl`: bbox 104,0 × 279,8 × 4,0 mm, volume 95,95 cm³, uma casca,
  watertight;
- `prendedor-42.stl`: bbox 78,0 × 48,8 × 35,5 mm (x ±39, y 5,2..54,0, z 2,5..38),
  volume 18,53 cm³, uma casca, watertight;
- montado nominal: volume 114,48 cm³ = soma das peças (sem interseção);
- raios verticais no montado: topo da palmilha e das nervuras em z = 4,0 mm,
  vãos da cremalheira em z = 2,5 mm, topo da concha em z = 38,0 mm.

Massa maciça em ABS (1,04 g/cm³): ~119 g no conjunto; com preenchimento menor.

## Pontos em aberto (decidir antes do CAD de produção)

- Cremalheira na **palmilha** sobre a base do binding, ou peça que substitui
  a base?
- O prendedor fica **no pé** (sai junto) ou **no skate** (posiciona o dente e
  enfia o pé)?
- Onde exatamente escorrega: binding dianteiro, traseiro ou os dois?
- Calçado usado: número 42; forma do salto (reto ou com salto), altura do
  calcanhar, espessura da sola.
- O vão entre nervuras sob o calcanhar precisa de preenchimento/cobertura?

## Medidas a tomar (com o calçado)

- Comprimento do pé (calcanhar → dedão) e largura do calcanhar.
- Distância disponível atrás do calcanhar dentro do binding.
- Espessura da sola e geometria do salto.
- Curso útil da cremalheira.

## Estrutura

```
heel-lock/
├── README.md   # esta nota
└── cad/        # OpenSCAD, STLs da v1 e renders
```
