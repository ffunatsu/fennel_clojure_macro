(import-macros 
  {: def : get : str : defn}
  :clojure)

(macro wrap [a b c]
  (list a b c))

(macro assert-eq [a b]
  `(if (= ,a ,b) true (do (print "assertion failed:") (macrodebug (wrap (assert-eq a ,b))))))


(def a "A")
(assert-eq a "A")

(def b [1 2 3])
(assert-eq (get b 1) 1)

(def c {:a "A" :b 2})
(assert-eq (get c :a) "A")
(assert-eq (get c :b) 2)

(assert-eq (str 1 2 3) "123")

(defn test1 [] "test1")
(defn add [a b] (+ a b))
(assert-eq (test1) "test1")
(assert-eq (add 1 2) 3)
