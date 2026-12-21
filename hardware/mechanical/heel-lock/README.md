# Prendedor de calcanhar com cremalheira (heel lock)

Ideia em exploração — 21/12/2026. Ainda sem medidas; nada aqui está pronto
para impressão.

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

## Pontos em aberto (decidir antes do CAD)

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
└── cad/        # modelos CAD (OpenSCAD/STL) — vazio até as medidas
```
