(define-fungible-token egcoin)

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

(define-data-var owner principal 'SP000000000000000000002Q6VF78) ;; TODO: replace with real owner address
(define-data-var total-supply uint u0)
(define-constant MAX-SUPPLY (some u1000000000)) ;; 1 billion EGCOIN with 6 decimals

(define-read-only (get-name)
  (ok "EG Coin"))

(define-read-only (get-symbol)
  (ok "EGC"))

(define-read-only (get-decimals)
  (ok u6))

(define-read-only (get-balance (account principal))
  (ok (ft-get-balance egcoin account)))

(define-read-only (get-total-supply)
  (ok (var-get total-supply)))

(define-read-only (get-token-uri)
  (ok (some "https://example.com/egcoin")))

(define-private (is-owner (sender principal))
  (is-eq sender (var-get owner)))

(define-public (mint (recipient principal) (amount uint))
  (begin
    (if (not (is-owner tx-sender))
        ERR-NOT-AUTHORIZED
        (let
          (
            (current-supply (var-get total-supply))
            (new-supply (+ current-supply amount))
          )
          (match MAX-SUPPLY max-supply
            (if (> new-supply max-supply)
                ERR-INSUFFICIENT-BALANCE
                (match (ft-mint? egcoin amount recipient)
                  minted-ok
                    (begin
                      (var-set total-supply new-supply)
                      (ok true))
                  err-code
                    (err err-code)))
            ;; if MAX-SUPPLY is none, treat as uncapped
            (match (ft-mint? egcoin amount recipient)
              minted-ok
                (begin
                  (var-set total-supply new-supply)
                  (ok true))
              err-code
                (err err-code)))))))

(define-public (transfer (amount uint) (sender principal) (recipient principal))
  (begin
    (if (< (ft-get-balance egcoin sender) amount)
        ERR-INSUFFICIENT-BALANCE
        (match (ft-transfer? egcoin amount sender recipient)
          transfer-ok
            (ok true)
          err-code
            (err err-code)))))

(define-public (burn (amount uint) (account principal))
  (begin
    (if (not (is-owner tx-sender))
        ERR-NOT-AUTHORIZED
        (if (< (ft-get-balance egcoin account) amount)
            ERR-INSUFFICIENT-BALANCE
            (match (ft-burn? egcoin amount account)
              burn-ok
                (begin
                  (var-set total-supply (- (var-get total-supply) amount))
                  (ok true))
              err-code
                (err err-code))))))
