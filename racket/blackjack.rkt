#lang racket

(provide (all-defined-out))

; blackjack implented in raacket.
(define (shuffle-deck)
  (shuffle (cartesian-product 
             '("A" 2 3 4 5 6 7 8 9 10 "J" "Q" "K")
             '("S" "C" "H" "D"))))

(define (make-deck)
  (let ([deck (shuffle-deck)])
    (define (draw)
      (when (empty? deck) (set! deck (shuffle-deck)))
      (let ([card (first deck)])
        (set! deck (rest deck))
        card))
    draw))

(define (card->number card)
  (let ([val (first card)])
    (cond
      [(number? val) val]
      [(string=? (first card) "A") 1]
      [else 10])))

(module* main #f
  (define deal (make-deck))
  (let loop ([n 52] [card (deal)])
    (if (< n 1) #t
        (begin
          (display card)
          (display " ")
          (displayln (card->number card))
          (loop (- n 1) (deal))))))



