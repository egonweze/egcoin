(define-trait sip-010-ft-trait
  (
    ;; SIP-010 standard interface for fungible tokens
    (get-name () (response (string-utf8 32) uint))
    (get-symbol () (response (string-utf8 32) uint))
    (get-decimals () (response uint uint))
    (get-balance (principal) (response uint uint))
    (get-total-supply () (response uint uint))
    (get-token-uri () (response (optional (string-utf8 256)) uint))
    (transfer (uint principal principal) (response bool uint))
  )
)