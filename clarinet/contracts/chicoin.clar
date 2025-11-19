;; title: chicoin
;; version: 1.0.0
;; summary: Simple fungible token for the chicoin project
;; description: Implements a basic fungible token with minting by the contract deployer and standard transfer and balance queries.

(define-fungible-token chicoin)

;; constants
(define-constant err-unauthorized (err u100))
(define-constant err-amount-zero (err u101))

;; data vars
(define-data-var contract-owner principal tx-sender)

;; read-only functions
(define-read-only (get-owner)
  (ok (var-get contract-owner)))

(define-read-only (get-balance (owner principal))
  (ok (ft-get-balance chicoin owner)))

(define-read-only (get-total-supply)
  (ok (ft-get-supply chicoin)))

;; private helper
(define-private (is-owner (who principal))
  (is-eq who (var-get contract-owner)))

;; public functions
(define-public (mint (amount uint) (recipient principal))
  (begin
    (if (not (is-owner tx-sender))
        err-unauthorized
        (if (is-eq amount u0)
            err-amount-zero
            (ft-mint? chicoin amount recipient)))) )

(define-public (transfer (amount uint) (sender principal) (recipient principal))
  (begin
    (if (is-eq amount u0)
        err-amount-zero
        (ft-transfer? chicoin amount sender recipient))))
