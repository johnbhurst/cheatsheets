#import "@preview/boxed-sheet:0.1.2": *
#import "@preview/cetz:0.5.2": angle, canvas, draw
#import draw: circle, content, line
#import "@preview/physica:0.9.8": *

#let homepage = link("https://github.com/johnbhurst/")[https://github.com/johnbhurst/]
#let author = "John Hurst"
#let title = "Quantum Math Cheat Sheet"

#show: boxedsheet.with(
  title: title,           // Title of document
  homepage: homepage,     // Homepage of author
  authors: author,        // Author Name
  write-title: true,      // Writes Title on the first page
  title-align: left,      // Position of titles in concept box
  title-number: true,     // Whether to numbered the title (Default = true)
  title-delta: 2pt,       // Fonts delta for title scaling (Default = 1pt)
  scaling-size: false,    // Whether to scale the titles (Default = false)
  font-size: 5.5pt,       // Size of font (Default = 5.5pt)
  line-skip: 5.5pt,       // Size of line-skip (Default = 5.5pt)
  x-margin: 10pt,         // Margin on x-axis (Default = 30pt)
  y-margin: 20pt,         // Margin on y-axis (Default = 0pt)
  num-columns: 4,         // Number of columns (Default = 5)
  column-gutter: 2pt,     // Space between columns (Default = 4pt)
  numbered-units: false,  // Numbering of units (Default = false)
//   color-box: my-colors    // Color scheme of boxes
)
// = Quantum Math Cheat Sheet

// https://diagrams.janosh.dev/bloch-sphere
// #set page(width: auto, height: auto, margin: 8pt)
#align(center)[
#canvas(padding: 0.5cm, {
  // Helper coordinates
  let rad = 2.5
  let vec-a = (rad / 3, rad / 2)
  let phi-point = (rad / 3, -rad / 5)
  let mark = (end: "stealth", fill: black)

  // Bloch vector
  line((0, 0), vec-a, mark: (start: "circle", end: "circle", fill: black, scale: .5, anchor: "center"))

  // Dashed line forming angle
  line((0, 0), phi-point, style: "dashed")
  line(phi-point, vec-a, style: "dashed")
  // Axes
  let arrow-extend = 1.15
  line((0, 0), (-rad / 5 * 1.2, -rad / 3 * 1.2), mark: mark, name: "x1")
  content("x1.end", [$x_1$], anchor: "north")

  line((0, 0), (arrow-extend * rad, 0), mark: mark, name: "x2")
  content("x2.end", [$x_2$], anchor: "west")

  line((0, 0), (0, arrow-extend * rad), mark: mark, name: "x3")
  content("x3.end", [$x_3$], anchor: "south")

  // Angles
  angle.angle(
    (0, 0),
    (-1, -calc.tan(60deg)),
    (1, -calc.tan(30deg)),
    label: [$phi$],
    stroke: (paint: gray, thickness: .5pt),
    mark: (end: "stealth", fill: gray, scale: .7),
  )

  angle.angle(
    (0, 0),
    (1, calc.tan(60deg)),
    (1, calc.tan(90deg)),
    label: [$theta$],
    stroke: (paint: gray, thickness: .5pt),
    mark: (start: "stealth", fill: gray, scale: .7),
    label-radius: 0.75,
  )

  // Sphere
  circle((0, 0), radius: rad)
  circle((0, 0), radius: (rad, rad / 3), stroke: (dash: "dashed"), fill: gray.transparentize(70%))
})
]

= Basic Objects

#concept-block[
#inline("Kets and Bras")
#columns(2)[
$ ket(0) = vec(1,0) $
$ ket(1) = vec(0,1) $
$ ket(psi) = vec(alpha,beta), |alpha|^2+|beta|^2=1 $

#colbreak()
$ bra(0) = vec(1,0)^dagger = vecrow(1,0) $
$ bra(1) = vec(0,1)^dagger = vecrow(0,1) $
$ bra(psi) = vec(alpha,beta)^dagger = vecrow(alpha,beta) $
]

#inline("Pauli eigenstates")
Z basis:
$ ket(0), quad ket(1) $
X basis:
$ ket(+) = 1/sqrt(2) (ket(0) + ket(1)), quad ket(-) = 1/sqrt(2) (ket(0) - ket(1)) $
Y basis:
$ ket(i) = 1/sqrt(2) (ket(0) + i ket(1)), quad ket(-i) = 1/sqrt(2) (ket(0) - i ket(1)) $
]

= Inner and Outer Products

#concept-block[
#inline("Inner Product")
$ bra(phi) (a ket(psi) + b ket(chi)) &= a braket(phi,psi) + b braket(phi,chi) \
 braket(phi,psi) &= braket(psi,phi)^* \
 braket(phi) &= norm(phi)^2 \
 braket(i,j) &= delta_(i j) $

#inline("Outer Product")
If 
$ ket(psi) = vec(a,b), quad bra(phi) = vecrow(c^*,d^*) $
then
$ ketbra(psi,phi) = mat(a c^*, a d^* ; b c^*, b d^*) $

Interpretation: 
$ (ketbra(psi,phi)) ket(x) = ket(psi) ( braket(phi,x)) $
]
    
= Identity Resolution

#concept-block[
For an orthonormal basis ${ket(i)}$:
$ I = sum_i ket(i) bra(i) $
Example (single qubit):
$ I = ketbra(0,0) + ketbra(1,1) $
Useful for inserting identities:
$ ket(psi) = sum_i ketbra(i) ket(psi) $
]

= Operators

#concept-block[
An operator acts on a ket:
$ A ket(psi) $
Bra transformation: 
$ bra(psi) A  = (A^dagger ket(psi))^dagger $
Matrix element:
$ braket(i,A,j) $

Operator expansion:
$ A = sum_(i j) A_(i j) ketbra(i,j) $
]

= Adjoint (Hermitian Conjugate)
#concept-block[
Rules:
$ (ket(psi))^dagger &=  bra(psi) \
  (bra(psi))^dagger &= ket(psi) \
  (A B)^dagger &= B^dagger A^dagger \
  (a A)^dagger &= a^* A^dagger $
Outer product:
$ (ketbra(psi,phi))^dagger = ketbra(phi,psi) $
]

= Expectation Values
#concept-block[
Expectation of observable $A$:
$ expval(A)_psi = braket(psi,A,psi) $    
Eigenvalue property:

If
$ A ket(psi) = lambda ket(psi) $
then
$ expval(A)_psi = lambda $
]

= Projection Operators
#concept-block[
Projection onto state $ket(psi)$:
$ P_psi = ketbra(psi,psi) $

#inline("Properties")
Idempotent:
$ P_psi^2 = P_psi $
Hermitian:
$ P_psi^dagger = P_psi $
Action:
$ P_psi ket(phi) = ketbra(psi,psi) ket(phi)  = ket(psi) braket(psi,phi) $
Projection onto subspace:
$ P = sum_i ketbra(i,i) $
]

= Tensor Products
#concept-block[
Multi-qubit states use tensor products.
$ ket(psi) times.o ket(phi) $
Often written without a symbol:
$ ket(psi) ket(phi) $
Example:
$ ket(01) = ket(0) \otimes ket(1) $
#inline("Tensor product rules")
Distributive:
$ (A + B) times.o C = A times.o C + B times.o C $
Operator product:
$ (A times.o B)(C times.o D) = A C times.o B D $
Adjoint:
$ (A times.o B)^dagger = A^dagger times.o B^dagger $
Scalar:
$ (a A) times.o B = a (A times.o B) $
Operator action:
$ (A times.o B)(ket(psi) times.o ket(phi)) = (A ket(psi)) times.o (B ket(phi)) $
]

= Tensor Products of Operators
#concept-block[
If 
$ A = sum a_(i j)ketbra(i,j), quad
  B = sum b_(k l)ketbra(k,l) $
then
$ A times.o B = sum a_(i j) b_(k l) ket(i)ket(k)bra(j)bra(l) $  
Dimension rules:
If
$ A in CC^(n times n), B in CC^(m times m) $
then
$ A times.o B in CC^(n m times n m) $
]

= Pauli Matrices
#concept-block[
#inline("Definitions")    
$ X = mat(0, 1; 1, 0), quad
  Y = mat(0, -i; i, 0), quad
  Z = mat(1, 0; 0, -1) $

#inline("Key properties")
Hermitian:
$ X^dagger = X, quad Y^dagger = Y, quad Z^dagger = Z $
Unitary:
$ X^2 = I, quad Y^2 = I, quad Z^2 = I $
Anticommutation:
$ {X,Y} = 0, quad {Y,Z} = 0, quad {Z,X} = 0 $
Commutation:
$ [X,Y] = 2 i Z, quad [Y,Z] = 2 i X, quad [Z,X] = 2 i Y $

#inline("Multiplication rules")
$ X Y = i Z, quad Y Z = i X, quad Z X = i Y $
$ Y X = -i Z, quad Z Y = -i X, quad X Z = -i Y $

#inline("Pauli basis expansion")
Any single-qubit operator:
$ A = a_0 I + a_x X + a_y Y + a_z Z $
Coefficients:
$ a_i = 1/2 tr(A sigma_i) $
]

= Common quantum gates
#concept-block[
#columns(2)[
$ H = 1/sqrt(2) mat(1, 1; 1, -1) $
$ R_phi = mat(e^(-i phi/2), 0; 0, e^(i phi/2)) $

#colbreak()
$ R_x (theta) = mat(cos theta/2, -i sin theta/2; -i sin theta/2, cos theta/2) $
$ R_y (theta) = mat(cos theta/2, -sin theta/2; sin theta/2, cos theta/2) $
]
]

= Controlled Operators
#concept-block[
Controlled-U gate:
$ italic("CU") = ketbra(0) times.o I + ketbra(1) times.o U $
Example: _CNOT_
$ italic("CNOT") = ketbra(0) times.o I + ketbra(1) times.o X $
]

= Operator Identities Useful in Calculations
#concept-block[
Insert identity:
$ braket(psi,A,phi) = sum_i braket(psi,i) braket(i,A,phi) $
Trace identity:
$ tr(ketbra(psi,phi)) = braket(phi,psi) $
Swap rule:
$ (bra(a) times.o bra(b)) (ket(c) times.o ket(d)) = braket(a,c) braket(b,d) $
]

= Spectral Decomposition
#concept-block[
If $A$ has eigenvectors $ket(v_i)$ with eigenvalues $lambda_i$:
$ A = sum_i lambda_i ketbra(v_i,v_i) $
]

= Measurement Probabilities
#concept-block[
If measuring in basis ${ket(i)}$:
$ P(i) = |braket(i,psi)|^2 $
Post-measurement state:
$ ket(psi') = ket(i) braket(i,psi) / sqrt(P(i)) $
]


