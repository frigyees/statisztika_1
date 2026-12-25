// One macro per symbol. After a multi-letter
// subscript leave a space before a parenthesis: `EE_vt (T)`.

#let Var = math.op("Var")
#let Cov = math.op("Cov")
#let Bin = math.op("Bin")
#let Bern = math.op("Bernoulli")
#let MSE = math.op("MSE")
#let argmin = math.op("arg min", limits: true)
#let ind = $bold(1)$                    // indicator, used as ind[X_i <= x]

#let vt = $theta.alt$
#let Lik = $cal(L)$

// Sample, realization, means
#let uX = $underline(X)$
#let uY = $underline(Y)$
#let ux = $underline(x)$
#let uy = $underline(y)$
#let Xbar = $overline(X)$
#let Ybar = $overline(Y)$
#let xbar = $overline(x)$

// Empirical variance S_n^2, corrected S_n^(*2), corrected deviation S_n^*
#let snsq = $S_n^2$
#let scsq = $S_n^(*2)$
#let sc = $S_n^*$
#let sXsq = $S_X^(*2)$
#let sYsq = $S_Y^(*2)$

// Ordered sample and empirical distribution function
#let os(k) = $X_((#k))^*$
#let xos(k) = $x_((#k))^*$
#let Fn = $F_n^*$

// Modes of convergence
#let conv(what) = $class("relation", limits(arrow.r.long)^what)$
#let asto = conv("m.b.")
#let pto = conv($PP$)
#let msto = conv($L^2$)
#let dto = conv($d$)
#let simH = $class("relation", limits(tilde)^(H_0))$       // distribution under H_0
#let approxH = $class("relation", limits(approx)^(H_0))$
#let dtoH = $class("relation", limits(arrow.r.long)^(d\, thin H_0))$

// Linear model
#let bX = $upright(bold(X))$
#let bH = $upright(bold(H))$
#let bI = $upright(bold(I))$
#let bbeta = $bold(beta)$
#let bhat = $hat(bold(beta))$
#let beps = $bold(epsilon)$
#let bzero = $bold(0)$
#let ba = $bold(a)$
#let tp = $top$
