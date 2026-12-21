# Pesquisa — formato de palmilha e base curva

Anotação de pesquisa, 21/12/2026. Perguntas do Angelo: qual é um bom formato de
palmilha, como medir a base curva do skate e dá para imprimir. Números de
literatura e medições estão anotados com a fonte.

## 1. Formato de palmilha — o que a literatura mostra

Não existe uma geometria ótima única; a revisão sistemática de análise por
elementos finitos (45 artigos) diz que a evidência é limitada e que o índice de
conformidade ideal ainda não está estabelecido. O que aparece de consistente:

- **Copo de calcanhar (heel cup)** profundo e anatômico para centralizar o
  calcâneo e manter o coxim plantar sob o calcanhar. Num estudo de otimização
  por Taguchi (paciente pediátrica com paraplegia espástica e pé plano
  valgo), os níveis testados foram: altura do arco 42 mm, profundidade do copo
  de calcanhar 20 mm, espessura da palmilha 10 mm e EVA; essa combinação deu a
  menor pressão plantar de pico (0,087 MPa). Nesse modelo a altura do arco foi
  o fator dominante para pressão plantar (79,4% da variância) e a profundidade
  do copo de calcanhar o mais influente para tensão (40,2%). É um estudo de
  um paciente só — orienta faixas, não é receita.
- **Suporte do arco medial** conformado ao pé. Aumenta contato e reduz picos,
  mas o próprio estudo e a revisão alertam que suporte em excesso carrega
  tecido mole; o parâmetro precisa ser ajustado ao pé, não copiado.
- **Materiais de baixo módulo e estruturas vazadas** (plug-and-hole, malhas)
  reduzem pressão local; aumentar espessura e reduzir rigidez também ajuda,
  mas há um limite superior (efeito satura).
- **Transições suaves, bordas arredondadas e boa conformidade** evitam picos
  secundários nas bordas. É por isso que copo alto de parede reta e aro vivo
  não é bom: concentra carga na borda.
- Em revisão de palmilhas impressas em 3D (4 estudos clínicos), houve mais
  conforto e alívio de pressão em pé plano flexível, úlcera diabética e
  fasciíte plantar comparado com palmilha tradicional; as limitações são
  custo, materiais e necessidade de validação. Um trabalho de caso imprimiu
  palmilhas completas em TPU flexível (Prusa i3 MK3S) a partir de escaneamento
  do pé, com quatro protótipos testados em campo.
- Estudos específicos de copo de calcanhar: palmilha com copo de calcanhar +
  suporte de arco melhorou o equilíbrio em pé em idosos (45 participantes,
  8 semanas); palmilha impressa em 3D com suporte de calcanhar por elevação do
  arco reduziu a pressão de pico sob o calcanhar em 30 homens saudáveis.

### Leitura para a Maldita

O que faz sentido no nosso heel lock, nesta ordem:

1. **Copo de calcanhar anatômico** (elíptico, mais alto atrás, descendo para os
   lados, aro com flare e chanfro) — já está na v3. O copo v2 era cilíndrico,
   com 34 mm de altura e aro reto; a v3 usa 20 mm atrás, 13 mm nos lados e
   7 mm nas pontas, seção interna 70 × 72 mm, parede 4 mm, flare 2 mm.
2. **Suporte do arco medial** — próximo passo ortopédico de verdade, mas exige
   medir o pé (escaneamento ou molde). Não dá para escolher a altura do arco
   no chute; a literatura mostra que o parâmetro é dominante, o que corta para
   os dois lados.
3. **Calcanhar esquerdo/direito** — arco medial é assimétrico; a v3 ainda é
   simétrica. Separar L/R depois da medição.
4. **Material** — TPU flexível (Shore 85–95A) para o copo e a língua; ABS/PETG
   só para protótipo dimensional. O copo em TPU vai flexionar; a parede de
   4 mm é o ponto a testar.

Referências:

- Alsaleh DM, Bilgili F, Bayraktar M, Arslan YZ. *Finite Element-Based
  Biomechanical Evaluation of Patient-Specific Insoles for a Pediatric Patient
  with Hereditary Spastic Paraplegia Using the Taguchi Method.*
  Bioengineering (Basel). 2025;12(12):1323. doi:10.3390/bioengineering12121323
  (PMC12730074).
- Li X, Gao M, Chen TLW, et al. *Finite element analysis of foot-insole
  biomechanics for insole design: a systematic review.* Front Bioeng
  Biotechnol. 2026;14:1994273. doi:10.3389/fbioe.2026.1994273 (PMC13750745).
- Chang MC, Choo YJ. *Comparative Efficacy of 3D-Printed Insoles in Managing
  Common Foot Conditions: A Review.* Med Sci Monit. 2025;31:e947252.
  doi:10.12659/MSM.947252 (PMC11831857).
- Jin H, Xu R, Wang S, Wang J. *Use of 3D-Printed Heel Support Insoles Based
  on Arch Lift Improves Foot Pressure Distribution in Healthy People.*
  Med Sci Monit. 2019;25:7175–7181. doi:10.12659/MSM.918763 (PMC6777389).
- Chen TH, Chou LW, Tsai MW, Lo MJ, Kao MJ. *Effectiveness of a heel cup with
  an arch support insole on the standing balance of the elderly.* Clin Interv
  Aging. 2014;9:351–356. doi:10.2147/CIA.S56268 (PMC3933423).
- Danko M, Sekac J, Dzivakova E, Zivcak J, Hudak R. *3D Printing of Individual
  Running Insoles – A Case Study.* Orthop Res Rev. 2023;15:105–118.
  doi:10.2147/ORR.S399624 (PMC10237191).

## 2. Base curva — o que o arquivo do repo mede

`hardware/mechanical/curvatura skate.STL` tem 24 vértices, 44 faces, 2 mm de
espessura (z = 0..2) e é uma lua entre uma corda reta e um arco no plano XY.
Os 10 pontos do arco ajustam a um círculo com resíduo máximo de 0,004 mm:

| Grandeza | Medido |
|---|---|
| Raio | **670,1 mm** |
| Corda (entre pontas) | 182,57 mm |
| Flecha (altura do arco) | 6,17 mm |
| Ângulo total | 15,66° |
| Comprimento do arco | 183,1 mm |
| Espessura do STL (eixo Z) | 2,0 mm |

Se a mesma curvatura for aplicada à corda de 280 mm da palmilha inteira:
flecha **14,79 mm**, ângulo **24,12°**, arco **282,1 mm**. Ou seja: se o
comprimento todo da palmilha tiver de seguir a base, a peça rígida não fica
rente — ou encosta nas pontas, ou levanta 14,8 mm no meio.

**Cuidado:** o STL não diz se esse arco é no sentido comprimento (rocker/
camber) ou na largura, nem qual face é a de apoio. Antes de projetar a palmilha
curvada, confirmar na prancha/binding.

### Como medir na base do skate

1. Apoiar o skate de forma que o trecho da base onde a palmilha assenta fique
   livre. Marcar o vão de apoio (ex.: entre os parafusos do binding).
2. Encostar uma régua de aço/barra reta nas duas extremidades do vão, pela
   linha central, e medir com paquímetro (haste de profundidade) ou calço/
   lâmina a maior folga no meio: essa é a flecha `s`; a distância entre os
   pontos de apoio é a corda `c`.
3. Calcular `R = (c²/4 + s²) / (2s)`.
   Exemplo do arquivo: c = 182,57 mm e s = 6,17 mm → R = 678 mm pela fórmula
   da corda/flecha; o ajuste de círculo nos pontos que existem no STL dá
   670 mm (a diferença de 1% é o arredondamento dos pontos).
4. Repetir no sentido transversal (largura, ex.: 90–100 mm) para ver se há
   concavidade lateral e em pontos diferentes; o deck pode ter curvatura
   composta (não circular).
5. Se não couber régua, foto lateral com uma régua no mesmo plano, câmera
   perpendicular e a ≥1 m; medir em pixels e converter pela régua. Serve para
   conferir; para o projeto, paquímetro é melhor.
6. Medir a base com o binding montado e desmontado: o binding pode forçar a
   prancha ou ter assentamento próprio.

## 3. Dá para imprimir?

Sim, mas depende do que for:

- **Cupom de curvatura**: uma tira de 2 mm de espessura seguindo o arco de
  183 mm (corda 182,6 / flecha 6,2) cabe na mesa da Ender 3 (220 × 220) e
  serve para conferir o raio na base antes de gastar filamento na palmilha.
- **Palmilha de 280 × 104 mm**: na Ender 3 (220 × 220) não cabe inteira em
  nenhuma rotação (a 45° a caixa ainda fica ~271 × 271 mm). Precisa dividir em
  duas peças (calcanhar + antepé), ou usar impressora com mesa ≥ 300 mm.
- **Rígida (ABS/PLA) de 4 mm, chata**: sobre a base curva de R ≈ 670 mm ela
  apoia nas pontas e deixa a flecha de 6,2 mm (183 mm) ou 14,8 mm (280 mm) no
  meio; não fica nivelada. Seria preciso modelar a face inferior com a curva
  (fácil de imprimir de cabeça para baixo, inclinação máxima ~8–12°) ou
  aceitar o vão.
- **TPU 95A**: uma palmilha de 4 mm flexiona para acompanhar o arco e
  absorve vibração; é o caminho natural para a base curva. Na Ender 3 com
  extrusor Bowden, imprimir devagar (ex.: 15–25 mm/s) e sem retração longa;
  se a Medusa tiver extrusor direto, é a impressora preferível. O copo v3 de
  4 mm de parede é o ponto frágil em TPU — testar antes de confiar.
- **Heel lock completo**: os STLs da v3 (palmilha + prendedor) são imprimíveis
  como protótipo. A língua tem 1,5 mm e o dente 1,2 mm de altura; em TPU vão
  flexionar, em ABS ficam mais firmes. Testar em ABS primeiro para aferir a
  geometria e o engate, depois trocar para TPU no que precisa de conforto.

Nada disso foi impresso ainda; a lista acima é viabilidade geométrica, não
resultado de bancada.

## 4. Estrutura

```
heel-lock/
├── README.md                    # estado e cotas do CAD
├── pesquisa-palmilha-e-base.md  # esta nota
└── cad/                         # OpenSCAD, STLs e renders
```
