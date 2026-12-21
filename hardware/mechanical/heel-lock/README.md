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
- A concha ortopédica de 4 mm de parede em TPU é rígida o suficiente para
  conter o calcanhar; em ABS é o protótipo dimensional.
- O prendedor pode ser peça única impressa em TPU/ABS, preso por baixo do
  heel strap ou fixado na palmilha.

## Pesquisa e medições da base

Ver [`pesquisa-palmilha-e-base.md`](pesquisa-palmilha-e-base.md): revisão do
que faz um bom formato de palmilha, medição do arco do
`curvatura skate.STL` (R = 670,1 mm; corda 182,6; flecha 6,17) e o que dá para
imprimir (limites de mesa, TPU × rígido).

## CAD — v3 (medidas típicas de pé 42, provisórias)

Arquivos em `cad/`:

- `heel-lock.scad` — paramétrico; medidas no topo do arquivo
- `palmilha-42.stl` — palmilha com o recorte e a cremalheira rebaixada
- `prendedor-42.stl` — concha ortopédica + língua + dente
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
- A **concha agora é ortopédica**: seção elíptica 70 × 72 mm internos, parede
  4 mm, abertura (flare) de 2 mm e chanfro de 0,8 mm no aro; altura variável:
  **20 mm atrás**, 13 mm nos lados e 7 mm nas pontas, em arco de ±105°.
  Assenta em z = 4,0 (base nivelada com a palmilha).
- A concha fica **dentro do contorno da palmilha**: na posição nominal a
  traseira externa na base fica em y = 5 mm e o aro externo mais alto em
  y = 3 mm (3 mm de aba de palmilha atrás); nunca passa de y = 0 no curso.

Dimensões adotadas para pé 42 (comprimento do pé assumido 265 mm):

| Item | Valor |
|---|---|
| Palmilha | 280 × 104 mm, 4,0 mm de espessura; talão 90 mm de largura; piso do recorte em z = 1,3 |
| Cremalheira | faixa central de 24 mm; 4 nervuras em y = 11, 19, 27, 35 mm; passo 8 mm; topo em z = 2,5 (3,0 mm de largura); base em z = 1,3 (6,0 mm); vãos (vales) em y = 15, 23, 31 mm |
| Língua | disco do calcanhar de raio 36 mm + extensão de 26 mm de largura até yc + 56 mm; espessura 1,5 mm (z = 2,5..4,0) |
| Concha | elipse interna 70 (X) × 72 (Y) mm; parede 4,0 mm; flare 2,0 mm; altura 20 mm atrás (z = 24), 13 mm nos lados (z = 17) e 7 mm nas pontas (z = 11); arco ±105° |
| Posição nominal | centro em y = 45 mm; parede interna traseira em y = 9 mm; ponta do pé em y = 274 mm (6 mm até a ponta da palmilha) |
| Dente | embaixo da língua, centro em y = yc − 30; largura em X 23,4 mm; trapézio 3,6 mm em z = 2,5 × 1,2 mm em z = 1,3; centro em y = 15 mm no nominal (vale entre nervuras 11 e 19) |
| Ajuste | passo de 8 mm: yc = 45 / 53 / 61 → dente em y = 15 / 23 / 31; 16 mm de curso para pé menor |

Conferências medidas no STL (21/12/2026):

- `palmilha-42.stl`: bbox 104,0 × 279,8 × 4,0 mm, volume 80,17 cm³, uma casca,
  watertight;
- `prendedor-42.stl`: bbox 82,0 × 98,0 × 22,7 mm (x ±41, y 3,0..101,0,
  z 1,3..24,0), volume 17,24 cm³, uma casca, watertight;
- montado nominal: volume 97,41 cm³ = soma das peças (sem interseção);
- raios verticais no montado: topo da língua em z = 4,0 mm, topo das nervuras
  em z = 2,5, piso do recorte em z = 1,3; aro da concha em z = 24,0 atrás e
  16,7 no lado (x = 38, y = 45).

Massa maciça em ABS (1,04 g/cm³): ~101 g no conjunto; com preenchimento menor.

## Pontos em aberto (decidir antes do CAD de produção)

- **Fixação (decidido 21/12/2026): parafusar na prancha**, não prender pelo
  binding. Falta definir o padrão de furos (medidas da prancha) e o modelo de
  parafuso; ver restrições de espessura e curva abaixo.
- Cremalheira na **palmilha** sobre a base do binding, ou peça que substitui
  a base?
- O prendedor fica **no pé** (sai junto) ou **no skate** (posiciona o dente e
  enfia o pé)?
- Onde exatamente escorrega: binding dianteiro, traseiro ou os dois?
- Calçado usado: número 42; forma do salto (reto ou com salto), altura do
  calcanhar, espessura da sola.
- O recorte é varrido para o ajuste: na posição nominal sobram 16 mm de
  recorte exposto à frente da língua (y = 100..116 mm, piso em z = 1,3).
- **Arco medial** (próximo passo ortopédico) depende de medir o pé; a v3 é
  simétrica, sem separação esquerdo/direito.

## Medidas a tomar (com o calçado)

- Comprimento do pé (calcanhar → dedão) e largura do calcanhar.
- Distância disponível atrás do calcanhar dentro do binding.
- Espessura da sola e geometria do salto.
- Curso útil da cremalheira.
- Curvatura real da base: ver procedimento em `pesquisa-palmilha-e-base.md`.

## Estrutura

```
heel-lock/
├── README.md                    # esta nota
├── pesquisa-palmilha-e-base.md  # pesquisa e medições
└── cad/                         # OpenSCAD, STLs da v3 e renders
```
