;; Wedding Insurance - Vendor Management Contract
;; Handles vendor registration, verification, and contract management

;; Constants
(define-constant CONTRACT-OWNER tx-sender)
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-VENDOR-NOT-FOUND (err u101))
(define-constant ERR-VENDOR-ALREADY-EXISTS (err u102))
(define-constant ERR-INVALID-RATING (err u103))
(define-constant ERR-CONTRACT-NOT-FOUND (err u104))
(define-constant ERR-INSUFFICIENT-FUNDS (err u105))

;; Data Variables
(define-data-var next-vendor-id uint u1)
(define-data-var next-contract-id uint u1)

;; Data Maps
(define-map vendors
  { vendor-id: uint }
  {
    owner: principal,
    name: (string-ascii 100),
    category: (string-ascii 50),
    verified: bool,
    rating: uint,
    total-contracts: uint,
    active-contracts: uint,
    created-at: uint
  }
)

(define-map vendor-contracts
  { contract-id: uint }
  {
    vendor-id: uint,
    client: principal,
    event-date: uint,
    service-type: (string-ascii 100),
    amount: uint,
    status: (string-ascii 20),
    created-at: uint,
    completed-at: (optional uint)
  }
)

(define-map vendor-ratings
  { vendor-id: uint, client: principal }
  {
    rating: uint,
    comment: (string-ascii 500),
    created-at: uint
  }
)

;; Public Functions

;; Register a new vendor
(define-public (register-vendor (name (string-ascii 100)) (category (string-ascii 50)))
  (let
    (
      (vendor-id (var-get next-vendor-id))
    )
    (asserts! (is-none (map-get? vendors { vendor-id: vendor-id })) ERR-VENDOR-ALREADY-EXISTS)
    (map-set vendors
      { vendor-id: vendor-id }
      {
        owner: tx-sender,
        name: name,
        category: category,
        verified: false,
        rating: u0,
        total-contracts: u0,
        active-contracts: u0,
        created-at: block-height
      }
    )
    (var-set next-vendor-id (+ vendor-id u1))
    (ok vendor-id)
  )
)

;; Verify a vendor (admin only)
(define-public (verify-vendor (vendor-id uint))
  (begin
    (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-NOT-AUTHORIZED)
    (match (map-get? vendors { vendor-id: vendor-id })
      vendor-data
      (begin
        (map-set vendors
          { vendor-id: vendor-id }
          (merge vendor-data { verified: true })
        )
        (ok true)
      )
      ERR-VENDOR-NOT-FOUND
    )
  )
)

;; Create a service contract
(define-public (create-contract (vendor-id uint) (event-date uint) (service-type (string-ascii 100)) (amount uint))
  (let
    (
      (contract-id (var-get next-contract-id))
    )
    (match (map-get? vendors { vendor-id: vendor-id })
      vendor-data
      (begin
        (asserts! (get verified vendor-data) ERR-NOT-AUTHORIZED)
        (map-set vendor-contracts
          { contract-id: contract-id }
          {
            vendor-id: vendor-id,
            client: tx-sender,
            event-date: event-date,
            service-type: service-type,
            amount: amount,
            status: "pending",
            created-at: block-height,
            completed-at: none
          }
        )
        (map-set vendors
          { vendor-id: vendor-id }
          (merge vendor-data {
            active-contracts: (+ (get active-contracts vendor-data) u1),
            total-contracts: (+ (get total-contracts vendor-data) u1)
          })
        )
        (var-set next-contract-id (+ contract-id u1))
        (ok contract-id)
      )
      ERR-VENDOR-NOT-FOUND
    )
  )
)

;; Complete a contract
(define-public (complete-contract (contract-id uint))
  (match (map-get? vendor-contracts { contract-id: contract-id })
    contract-data
    (match (map-get? vendors { vendor-id: (get vendor-id contract-data) })
      vendor-data
      (begin
        (asserts! (or (is-eq tx-sender (get client contract-data))
                     (is-eq tx-sender (get owner vendor-data))) ERR-NOT-AUTHORIZED)
        (map-set vendor-contracts
          { contract-id: contract-id }
          (merge contract-data {
            status: "completed",
            completed-at: (some block-height)
          })
        )
        (map-set vendors
          { vendor-id: (get vendor-id contract-data) }
          (merge vendor-data {
            active-contracts: (- (get active-contracts vendor-data) u1)
          })
        )
        (ok true)
      )
      ERR-VENDOR-NOT-FOUND
    )
    ERR-CONTRACT-NOT-FOUND
  )
)

;; Rate a vendor
(define-public (rate-vendor (vendor-id uint) (rating uint) (comment (string-ascii 500)))
  (begin
    (asserts! (and (>= rating u1) (<= rating u5)) ERR-INVALID-RATING)
    (match (map-get? vendors { vendor-id: vendor-id })
      vendor-data
      (begin
        (map-set vendor-ratings
          { vendor-id: vendor-id, client: tx-sender }
          {
            rating: rating,
            comment: comment,
            created-at: block-height
          }
        )
        (ok true)
      )
      ERR-VENDOR-NOT-FOUND
    )
  )
)

;; Read-only Functions

;; Get vendor details
(define-read-only (get-vendor (vendor-id uint))
  (map-get? vendors { vendor-id: vendor-id })
)

;; Get contract details
(define-read-only (get-contract (contract-id uint))
  (map-get? vendor-contracts { contract-id: contract-id })
)

;; Get vendor rating
(define-read-only (get-vendor-rating (vendor-id uint) (client principal))
  (map-get? vendor-ratings { vendor-id: vendor-id, client: client })
)

;; Check if vendor is verified
(define-read-only (is-vendor-verified (vendor-id uint))
  (match (map-get? vendors { vendor-id: vendor-id })
    vendor-data (get verified vendor-data)
    false
  )
)
