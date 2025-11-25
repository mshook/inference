(<- (child ?x ?y) (parent ?x ?y))

(<- (father ?x ?y) (and (parent ?x ?y) (male ?x)))

(<- (daughter ?x ?y) (and (child ?x ?y) (female ?x)))

(match '(p a b c a) '( p ?x ?y c ?x))

(match '( p ?x b ?y a) '( p ?y b c a))

(match '(p ?x) '(p ?x))

(match '(p ?v b ?x d (?z ?z))
       '(p a ?w c ?y ( e e))
       '((?v . a) (?w . b))) 

(match '(?x a) '(?y ?y))

(with-answer (p ?x ?y)
   (f ?x ?y))

(<- (parent donald nancy))

(with-answer (parent ?x ?y)
   (format t "~A is the parent of ~A. ~%" ?x ?y))

(<- (child ?x ?y) (parent ?y ?x))

(prove-simple 'parent '(donald nancy) nil)

(prove-simple >child '(?x ?y) nil)

(<- (child ?x ?y) (parent ?y ?x))

(<- (daughter ?y ?x) (and (child ?y ?x) (female ?y)))

(match '(child ?y ?x)
       '(child ?x ?y)
       '((?y . a) (?x . b)))

(with-answer (p ?x ?y)
  (f ?x ?y))

(with-answer (parent ?x ?y)
   (format t "~A is the parent of ~A. ~%" ?x ?y))

(clrhash *rules*)

(<- (parent donald nancy))
(<- (parent donald debbie))
(<- (male donald))
(<- (father ?x ?y) (and (parent ?x ?y) (male ?x)))
(<- (= ?x ?x))
(<- (sibling ?x ?y) (and (parent ?z ?x)
                         (parent ?z ?y)
                         (not (= ?x ?y))))
 
(with-answer (father ?x ?y)
   (format t "~A is the father of ~A. ~%" ?x ?y))

(with-answer (sibling ?x ?y)
   (format t "~A is the sibling of ~A. ~%" ?x ?y))
