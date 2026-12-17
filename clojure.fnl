(fn def [x1 x2]
  `(local ,x1 ,x2))

(fn get [x1 x2]
  `(. ,x1 ,x2))

(fn str [& args]
  `(.. ,(unpack args)))

(fn defn [& args]
  `(fn ,(unpack args)))

{:def def
 :get get
 :str str
 :defn defn}
