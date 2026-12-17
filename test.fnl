(require :clojure)

(macro dummy [a b c]
  (list a b c))

(macro assert-eq [a b]
  `(if (= ,a ,b) true (do (print "assertion failed:") (macrodebug (dummy (assert-eq a ,b))))))


(def a "A")
(assert-eq a "A")
