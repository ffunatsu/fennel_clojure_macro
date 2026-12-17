(macro def [x1 x2]
  `(local ,x1 ,x2))

(fn get [x1 x2]
  (. x1 x2))
