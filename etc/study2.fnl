(local a "a")

a

;------

(macro postfix3 [[x1 x2 x3]]
  (list x3 x2 x1))

(postfix3 ("world" "hello" print))

(macrodebug (postfix3 ("world" "hello" print)))

;------

(macro my-max [x y]
  `(let [x# ,x y# ,y]
     (if (< x# y#) y# x#)))

(my-max 1 2)

(macrodebug (my-max 1 2))

;------

(macro def [x1 x2]
  `(local ,x1 ,x2))

(def b "B!")

(macrodebug (def b "a"))

b
