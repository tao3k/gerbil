(def var [])

(def (get-var) => List
  var)

(def (set-var! (o : List))
  (set! var o))

(def (set-vars! . args)
  (set! var args))
