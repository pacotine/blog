#import "../engine.typ": *
#import "@preview/suiji:0.5.1": *
#show: styling

#let m = 30

#let random-int-points(n, min: 1, max: 50, seed: 42) = {
  let rng = gen-rng-f(seed)
  let (rng, xs) = integers-f(rng, low: min, high: max + 1, size: n)
  let (rng, ys) = integers-f(rng, low: min, high: max + 1, size: n)
  xs.zip(ys)
}

#let random = random-int-points(m*5, max: m)

#simulate(random, (:), m, 250)
