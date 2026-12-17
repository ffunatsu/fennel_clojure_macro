(import-macros 
  {: def : get : str}
  :clojure)

(macro dummy [a b c]
  (list a b c))

(macro assert-eq [a b]
  `(if (= ,a ,b) true (do (print "assertion failed:") (macrodebug (dummy (assert-eq a ,b))))))


(def a "A")
(assert-eq a "A")

(def b [1 2 3])
(assert-eq (get b 1) 1)

(def c {:a "A" :b 2})
(assert-eq (get c :a) "A")
(assert-eq (get c :b) 2)

(assert-eq (str 1 2 3) "123")
