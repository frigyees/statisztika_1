// Distributions, measure-theoretic model, modes of convergence
#import "../lib/style.typ": *
#import "../lib/notation.typ": *

= Eloszlások és konvergenciafajták <sec-distributions>

#topic[Nevezetes eloszlások. Konvergenciafajták. A valószínűségszámítás mértékelméleti modellje.]

== A statisztikában leggyakrabban előforduló eloszlások

A diszkrét és a folytonos alapeloszlásokat ismertnek tekintjük, ezért csak röviden idézzük fel őket. Részletesebben a statisztikában új, származtatott eloszlásokat tárgyaljuk. Ezek a khí-négyzet, a Student-féle $t$ és a Fisher--Snedecor-féle $F$, a normális mintából képzett próbastatisztikák eloszlásai.

*Bernoulli és binomiális.* A $Bern(p)$ eloszlás a ${0, 1}$ halmazon él, és $PP(1) = p$. A $Bin(n, p)$ definíció szerint $n$ független, azonos $p$ paraméterű Bernoulli-változó összegének eloszlása. Ha tehát $Y_1, dots, Y_n$ függetlenek és $Y_i tilde Bern(p)$, akkor $sum_(i=1)^n Y_i tilde Bin(n, p)$, amelynek súlyfüggvénye $binom(n, k) p^k (1-p)^(n-k)$. Innen azonnal $EE = n p$, és mivel független változók szórásnégyzete összeadódik, $Var = n p (1-p)$. Ezt az előállítást a későbbiekben többször használjuk, például az empirikus eloszlásfüggvénynél és az arányok próbájánál.

*Poisson.* A $cal(P)(lambda)$ eloszlás súlyfüggvénye $p_lambda (k) = e^(-lambda) lambda^k \/ k!$, ahol $k = 0, 1, 2, dots$, továbbá $EE = Var = lambda$. Ritka események számának modellje, és a $Bin(n, p)$ határeloszlása $n -> oo$, $n p -> lambda$ mellett.

*Egyenletes, exponenciális, normális.* Az $cal(U)[a, b]$ eloszlás sűrűsége $f = 1/(b-a)$ az $[a, b]$ intervallumon, $EE = (a+b)/2$ és $Var = (b-a)^2/12$. Az $"Exp"(lambda)$ eloszlás sűrűsége $f(x) = lambda e^(-lambda x)$, ha $x >= 0$, továbbá $EE = 1/lambda$ és $Var = 1/lambda^2$. Ez az eloszlás örökifjú (emlékezetnélküli). Az $cal(N)(mu, sigma^2)$ eloszlás sűrűsége
$ f(x) = 1/(sqrt(2 pi) thin sigma) e^(-(x-mu)^2\/(2 sigma^2)). $
Kitüntetett szerepét a centrális határeloszlás-tétel adja.

#definition(name: [$chi^2$‑eloszlás])[
  Ha $Z_1, dots, Z_m$ független standard normális változók ($Z_i tilde cal(N)(0, 1)$), akkor az
  $ X = sum_(i=1)^m Z_i^2 $
  valószínűségi változó eloszlása az _$m$ szabadsági fokú (centrális) khí-négyzet eloszlás_, jelben $X tilde chi^2(m)$.
] <def-chi>

*Intuíció.* A $chi^2(m)$ az $RR^m$‑beli standard normális vektor origótól vett távolságnégyzetének eloszlása. Ezért lép fel mindenütt, ahol normális eltérések négyzetösszegét vizsgáljuk, például a mintavarianciánál. Az $m$ szabadsági fok a függetlenül összeadott négyzetek száma. Mivel $EE(Z_i^2) = 1$, $Var(Z_i^2) = 2$, és a tagok függetlenek, $EE(X) = m$ és $Var(X) = 2m$. A $chi^2(m)$ egyben $"Gamma"(m/2, 1/2)$ eloszlás, amelynek sűrűsége $f(x) prop x^(m\/2 - 1) e^(-x\/2)$, ha $x > 0$.

#definition(name: [$t$‑eloszlás])[
  Ha $Y tilde cal(N)(0, 1)$ és $X tilde chi^2(m)$ függetlenek, akkor a
  $ T = Y/sqrt(X\/m) $
  változó eloszlása az _$m$ szabadsági fokú Student-féle $t$‑eloszlás_, jelben $T tilde t(m)$.
] <def-t>

*Intuíció.* A $t$‑eloszlás akkor keletkezik, amikor egy normális mennyiséget nem az ismert $sigma$ szórással, hanem egy adatból becsült, tehát maga is ingadozó szórással standardizálunk. A nevezőbeli $sqrt(X\/m)$ egy ilyen becsült szórás és az igazi szórás hányadosa, amely $1$ körül ingadozik. A $t$‑eloszlás ezért a normálishoz hasonló szimmetrikus harang, de vastagabb farkú, mert a becsült szórás további bizonytalanságot visz be. Ha $m -> oo$, akkor $sqrt(X\/m) -> 1$, és így $t(m) -> cal(N)(0, 1)$.

#definition(name: [$F$‑eloszlás])[
  Ha $X_1 tilde chi^2(m_1)$ és $X_2 tilde chi^2(m_2)$ függetlenek, akkor az
  $ F = (X_1\/m_1)/(X_2\/m_2) $
  változó eloszlása az _$(m_1, m_2)$ szabadsági fokú Fisher--Snedecor-féle $F$‑eloszlás_, jelben $F tilde F(m_1, m_2)$.
] <def-f>

*Intuíció.* Az $F$ két független varianciabecslés hányadosa, amelyek mindegyike egy $chi^2$‑változó a saját szabadsági fokával osztva. Ezért ez a természetes próbastatisztika két szórás összehasonlításánál (F-próba) és a varianciaanalízisben, ahol a csoportközi és a csoporton belüli varianciát hasonlítjuk össze. Ha mindkét variancia ugyanazt a $sigma^2$‑et becsli, akkor a hányados $1$ körül ingadozik. A definícióból következik, hogy $1\/F tilde F(m_2, m_1)$, és ha $T tilde t(m)$, akkor $T^2 tilde F(1, m)$.

== A valószínűségszámítás mértékelméleti modellje

A konvergenciafajták pontos definíciójához felidézzük a valószínűségi mező mértékelméleti felépítését.

#definition(name: [$sigma$‑algebra, mérték, mező])[
  Legyen $Omega$ egy alaphalmaz, $cal(P)(Omega)$ a hatványhalmaza. Egy $cal(F) subset.eq cal(P)(Omega)$ halmazrendszer _$sigma$‑algebra_, ha
  + $Omega in cal(F)$;
  + $A in cal(F)$ esetén $A^c in cal(F)$ (zárt a komplementerképzésre);
  + $A_1, A_2, dots in cal(F)$ esetén $union.big_(i=1)^oo A_i in cal(F)$ (zárt a megszámlálható unióra).

  Egy $PP: cal(F) -> [0, 1]$ függvény _(valószínűségi) mérték_, ha $PP(Omega) = 1$, és $PP$ _$sigma$‑additív_, azaz páronként diszjunkt $A_1, A_2, dots in cal(F)$ halmazokra
  $ PP(union.big_(i=1)^oo A_i) = sum_(i=1)^oo PP(A_i). $
  Az $(Omega, cal(F), PP)$ hármas _valószínűségi mező_.
]

#definition(name: [Mérhetőség, valószínűségi változó])[
  Egy $X: Omega -> RR$ függvény _($cal(F)$-)mérhető_, más szóval _valószínűségi változó_, ha minden $x in RR$‑re ${omega : X(omega) <= x} in cal(F)$. Ezzel egyenértékű, hogy minden Borel-halmaz ősképe $cal(F)$‑ben van. A mérhetőség biztosítja, hogy az ${X <= x}$ eseményeknek van valószínűségük.
]

== Konvergenciafajták <sec-conv>

Egy becslés jóságát gyakran azon mérjük, milyen értelemben tart a becsült értékhez, ahogy a mintaméret nő. Négy konvergenciafogalomra lesz szükségünk. Legyenek $X_n$ és $X$ valószínűségi változók ugyanazon az $(Omega, cal(F), PP)$ mezőn.

#definition(name: [Konvergenciafajták])[
  - _Majdnem biztos (1 valószínűségű) konvergencia_, jelben $X_n asto X$:
    $ PP({omega : X_n (omega) -> X(omega)}) = 1, $
    azaz $1$ annak az $omega$‑halmaznak a valószínűsége, amelyen a számsorozat pontonként konvergál.
  - _Sztochasztikus (valószínűségben való) konvergencia_, jelben $X_n pto X$:
    $ PP(abs(X_n - X) >= epsilon) -> 0 quad "minden" epsilon > 0"-ra." $
    A nagy eltérés valószínűsége tehát elenyészik, de rögzített $omega$‑ra az értékeknek nem kell konvergálniuk.
  - _$L^2$‑konvergencia_ (négyzetes középben való konvergencia), jelben $X_n msto X$:
    $ EE((X_n - X)^2) -> 0. $
  - _Eloszlásban való konvergencia_, jelben $X_n dto X$:
    $ F_(X_n) (x) -> F_X (x) quad F_X "minden" x "folytonossági pontjában". $
    Ez csak az eloszlásokra vonatkozik, az $omega$‑nkénti értékekre nem.
] <def-conv>

#theorem(name: [Az implikációk hierarchiája])[
  $ X_n asto X quad ==> quad X_n &pto X quad ==> quad X_n dto X, \
    X_n msto X quad ==> quad X_n &pto X. $
  A megfordítások általában nem igazak. Ha azonban a határérték konstans, akkor az eloszlásbeli konvergenciából sztochasztikus konvergencia is következik.
] <thm-conv>

#proof[
  _(a) $L^2$‑konvergenciából sztochasztikus._ A Markov-egyenlőtlenséget a nemnegatív $(X_n - X)^2$ változóra alkalmazva tetszőleges $epsilon > 0$‑ra
  $ PP(abs(X_n - X) >= epsilon) = PP((X_n - X)^2 >= epsilon^2) <= EE((X_n - X)^2)/epsilon^2 -> 0. $

  _(b) Majdnem biztosból sztochasztikus._ Rögzítsünk egy $epsilon > 0$‑t. Legyen $B_n = {abs(X_n - X) >= epsilon}$ és $C_n = union.big_(k >= n) B_k$, vagyis az az esemény, hogy az $n$‑edik tagtól kezdve valamikor nagy az eltérés. A $C_n$ halmazok csökkenő sorozatot alkotnak. Ha $X_k (omega) -> X(omega)$, akkor elég nagy $k$‑ra $abs(X_k (omega) - X(omega)) < epsilon$, tehát valamely $n$‑től kezdve $omega in.not C_n$. Így $inter.big_n C_n$ része annak a $0$ valószínűségű halmaznak, amelyen a sorozat nem konvergál, tehát $PP(inter.big_n C_n) = 0$. A mérték csökkenő halmazokra vonatkozó folytonossága miatt $PP(C_n) -> PP(inter.big_n C_n) = 0$. Mivel $B_n subset.eq C_n$, ezért $PP(B_n) <= PP(C_n) -> 0$, és ez a sztochasztikus konvergencia.

  _(c) Sztochasztikusból eloszlásbeli._ Legyen $x$ folytonossági pontja $F_X$‑nek, és legyen $epsilon > 0$ tetszőleges. Ha $X_n <= x$, de $X > x + epsilon$, akkor $abs(X_n - X) > epsilon$. Ezért
  $ PP(X_n <= x) <= PP(X <= x + epsilon) + PP(abs(X_n - X) > epsilon). $
  A jobb oldal második tagja $0$‑hoz tart, így $limsup_n F_(X_n) (x) <= F_X (x + epsilon)$. Hasonlóan, ha $X <= x - epsilon$, de $X_n > x$, akkor $abs(X_n - X) > epsilon$. Ezért
  $ PP(X_n <= x) >= PP(X <= x - epsilon) - PP(abs(X_n - X) > epsilon), $
  és így $liminf_n F_(X_n) (x) >= F_X (x - epsilon)$. Mivel $x$ folytonossági pont, $epsilon arrow.b 0$ mellett $F_X (x plus.minus epsilon) -> F_X (x)$, tehát $F_(X_n) (x) -> F_X (x)$.
]

#example(name: [A megfordítások cáfolata])[
  Tekintsük a $[0, 1]$ intervallumot a Lebesgue-mértékkel mint valószínűségi mezőt.

  _Sztochasztikusan konvergál, de majdnem biztosan nem._ Soroljuk fel a $[0, 1]$ egyre rövidülő, a szakaszon újra és újra végigvándorló részintervallumait:
  $ [0, 1], quad [0, 1/2], quad [1/2, 1], quad [0, 1/4], quad [1/4, 1/2], quad dots $
  Legyen $X_n$ az $n$‑edik intervallum indikátora. Az intervallumok hossza $0$‑hoz tart, így $PP(X_n = 1) -> 0$, tehát $X_n -> 0$ sztochasztikusan. Minden $omega in [0, 1]$ pontot azonban végtelen sok intervallum fed le, és végtelen sok nem. Az $X_n (omega)$ sorozat tehát végtelen sokszor $1$ és végtelen sokszor $0$, így sehol sem konvergál.

  _Majdnem biztosan konvergál, de $L^2$‑ben nem._ Legyen $X_n = n dot bold(1)_([0, 1\/n])$. Minden $omega > 0$‑ra elég nagy $n$‑től kezdve $X_n (omega) = 0$, így $X_n -> 0$ m.b. Ugyanakkor $EE(X_n^2) = n^2 dot 1/n = n -> oo$, tehát a sorozat $L^2$‑ben nem tart $0$‑hoz.
]
