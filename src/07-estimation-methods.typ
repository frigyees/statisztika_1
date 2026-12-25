// Maximum likelihood, method of moments, Bayes estimation
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Becslési módszerek <sec-methods>

#topic[Becslési módszerek: maximum likelihood, momentum, Bayes.]

== Maximum likelihood (ML) becslés

#definition(name: [ML-becslés])[
  A $hat(vt) = T(uX) in Theta$ statisztika a $vt$ _maximum likelihood becslése_, ha a likelihood függvény globális maximumhelye, azaz
  $ Lik_hat(vt) (ux) >= Lik_vt (ux) quad quad forall vt in Theta, thick forall ux. $
]

*Intuíció.* Azt a paraméterértéket választjuk, amely mellett a ténylegesen megfigyelt adat a legvalószínűbb.

*Kiszámítás.* Mivel a logaritmus szigorúan monoton nő, a likelihood és az $ell_vt (ux) = ln Lik_vt (ux)$ _log-likelihood_ maximumhelye azonos. A szorzat logaritmusa összeg, ezért a gyakorlatban szinte mindig $ell$‑t maximalizáljuk. Ha $Theta$ nyílt és $ell$ deriválható, akkor a maximumhely az
$ partial/(partial vt) thin ell_vt (ux) = 0 $
_likelihood-egyenlet_ megoldásai között van. A maximumot a második derivált, illetve a Hesse-mátrix segítségével ellenőrizzük. A Neyman--Fisher-faktorizáció miatt $ell_vt (ux) = ln g_vt (T(ux)) + ln h(ux)$, ezért az ML-becslés, ha egyértelmű, az elégséges statisztika függvénye.

#example(name: [ML-becslések])[
  _Poisson._ $ell_lambda = -n lambda + (sum_i x_i) ln lambda + "áll."$, így a $partial_lambda ell = -n + (sum_i x_i)/lambda = 0$ egyenletből $hat(lambda) = Xbar$. Ha $sum_i x_i > 0$, akkor $partial_lambda^2 ell = -(sum_i x_i)/lambda^2 < 0$, tehát ez valóban maximum.

  _Exponenciális._ $ell_lambda = n ln lambda - lambda sum_i x_i$, így a $partial_lambda ell = n/lambda - sum_i x_i = 0$ egyenletből $hat(lambda) = 1\/Xbar$.

  _Egyenletes._ Az $cal(U)[a, b]$ eloszlásra $Lik_(a,b) (ux) = (b-a)^(-n) thin ind[a <= xos(1), thin xos(n) <= b]$. A $(b-a)^(-n)$ tényező annál nagyobb, minél kisebb $b - a$. Az indikátor feltétele mellett a legrövidebb intervallumot az $hat(a) = os(1)$, $hat(b) = os(n)$ választás adja. A maximum itt nem deriválással, hanem a tartomány szélén adódik.

  _Normális._ A $partial_mu ell = 0$ és a $partial_(sigma^2) ell = 0$ egyenletből $hat(mu) = Xbar$ és $hat(sigma)^2 = snsq$. A Hesse-mátrix a megoldásban negatív definit.
] <ex-ml>

#proposition(name: [Az ML-becslés invarianciája])[
  Ha $hat(vt)$ ML-becslés $vt$‑ra, és $Psi$ kölcsönösen egyértelmű, akkor $Psi(hat(vt))$ ML-becslés $Psi(vt)$‑ra.
]

#proof[
  Legyen $eta = Psi(vt)$ az új paraméter. Mivel $Psi$ bijektív, $vt = Psi^(-1)(eta)$, és a likelihood az új paraméterezésben $tilde(cal(L))_eta (ux) := Lik_(Psi^(-1)(eta)) (ux)$. Ekkor minden $eta$‑ra
  $ tilde(cal(L))_eta (ux) = Lik_(Psi^(-1)(eta)) (ux) <= Lik_hat(vt) (ux) = tilde(cal(L))_(Psi(hat(vt))) (ux), $
  mert $hat(vt)$ maximalizálja a likelihoodot. Tehát $tilde(cal(L))$ maximumhelye $Psi(hat(vt))$, azaz $Psi(hat(vt))$ az $eta = Psi(vt)$ ML-becslése. Az állítás a _profil-likelihood_ segítségével nem injektív $Psi$‑re is kiterjeszthető.
]

== Momentum-módszer

Az elméleti momentumok a paraméter függvényei. A módszer ezeket egyenlővé teszi a megfigyelt (empirikus) momentumokkal, és a kapott egyenleteket megoldja a paraméterre.

Legyen $vt = (vt_1, dots, vt_k) in Theta subset.eq RR^k$, és válasszunk $k$ momentumot, általában az első $k$‑t:
$ m_j = EE_vt (X^j) = q_j (vt_1, dots, vt_k), quad quad j = 1, dots, k. $
Ha a $(q_1, dots, q_k)$ leképezés invertálható, és inverze $(h_1, dots, h_k)$, akkor a _momentum-becslés_
$ hat(vt)_j = h_j (hat(m)_1, dots, hat(m)_k), quad quad j = 1, dots, k, $
ahol $hat(m)_j = 1/n sum_(i=1)^n X_i^j$ a $j$‑edik empirikus momentum.

#example(name: [Egyenletes eloszlás])[
  Legyen $X_i tilde cal(U)[a, b]$ és $vt = (a, b)$. Ekkor $m_1 = (a+b)/2$ és $m_2 = (b-a)^2/12 + ((a+b)/2)^2$, így $m_2 - m_1^2 = (b-a)^2/12$. Mivel $hat(m)_1 = Xbar$ és $hat(m)_2 - hat(m)_1^2 = snsq$, az inverzből
  $ hat(a) = Xbar - sqrt(3) thin sqrt(snsq), quad quad hat(b) = Xbar + sqrt(3) thin sqrt(snsq). $
  Ez eltér az $(os(1), os(n))$ ML-becsléstől, és a momentum-módszer nem mindig adja a legjobb becslést. Poisson-, exponenciális és normális eloszlás esetén viszont a momentum- és az ML-becslés egybeesik.
]

== Bayes-becslés

A Bayes-megközelítés abban tér el az eddigiektől, hogy magát a $vt$ paramétert is valószínűségi változónak tekinti, amelynek eloszlásáról már az adat megfigyelése előtt is van feltevésünk.

#definition(name: [Prior, poszterior, Bayes-becslés])[
  Legyen $pi(vt)$ a $vt$ _prior_ (előzetes) eloszlása, $L(ux | vt)$ a likelihood. A Bayes-tétellel adódó _poszterior_ (utólagos) eloszlás
  $ pi(vt | ux) = (L(ux | vt) thin pi(vt))/(integral_Theta L(ux | vt') thin pi(vt') dif vt') prop L(ux | vt) thin pi(vt). $
  A $(vt - d)^2$ négyzetes veszteség mellett a _Bayes-becslés_ a poszterior várható érték,
  $ hat(vt)_"Bayes" = EE(vt | uX = ux) = integral_Theta vt thin pi(vt | ux) dif vt. $
]

*Intuíció.* A prior az adat előtti tudásunkat vagy bizonytalanságunkat tükrözi $vt$‑ról. Az adat beérkezésekor a likelihood átsúlyozza a priort, így azok a $vt$ értékek kapnak nagyobb poszterior valószínűséget, amelyek mellett a látott adat valószínűbb. A poszterior tehát az előzetes hit és az adatból származó evidencia kombinációja. Négyzetes veszteség mellett azért a poszterior átlaga a legjobb pontbecslés, mert az $EE[(vt - d)^2 | ux]$ várható veszteséget $d = EE(vt | ux)$ minimalizálja. Sok adat esetén a likelihood dominál. Ha a prior az igazi érték környezetének is pozitív súlyt ad, akkor a prior hatása eltűnik, és a Bayes-becslés a klasszikus (például ML-) becsléshez közelít.

#example(name: [Béta--binomiális])[
  Legyen $X tilde Bin(n, p)$, és legyen a prior $p tilde "Beta"(alpha, beta)$. Ekkor
  $ pi(p | x) prop p^x (1-p)^(n-x) dot p^(alpha-1) (1-p)^(beta-1) = p^(alpha+x-1) (1-p)^(beta+n-x-1), $
  tehát a poszterior $"Beta"(alpha + x, beta + n - x)$. A béta a binomiális eloszlás _konjugált_ priorja, mert a poszterior ugyanabba a családba esik. Innen
  $ hat(p)_"Bayes" = (alpha + x)/(alpha + beta + n). $
  A becslés a priornak megfelelő $alpha$ siker és $beta$ kudarc mint pszeudo-megfigyelések, valamint a tényleges adat keveréke. Ha $n -> oo$, akkor az $x\/n$ relatív gyakoriságtól való eltérése $0$‑hoz tart.
]
