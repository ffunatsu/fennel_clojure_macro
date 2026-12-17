(macro def [x1 x2]
  `(local ,x1 ,x2))

(def b [1 2 3])
(def b [1,2,3])

;(macrodebug (def b "a"))

b

(def c {:a 1 :b 2})

c

(fn get [x1 x2]
  (. x1 x2))

(:a c)
(get c :a)

(. c :a)
(. b 1)
(. b 2)

(get b 1)
(get b 2)
